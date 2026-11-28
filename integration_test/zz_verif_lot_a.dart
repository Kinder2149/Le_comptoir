// TEMPORAIRE : vÃ©rification finale du lot A (Ã  supprimer). PrÃ©pare les donnÃ©es avec le vrai
// moteur local, puis rejoue chaque Ã©cran ; chaque capture est annoncÃ©e par Â« CAP:nom Â» dans
// la sortie (une surveillance externe prend la capture par adb).
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:le_comptoir/classeur.dart';
import 'package:le_comptoir/depot_menus.dart' show FicheProduit;
import 'package:le_comptoir/courses.dart';
import 'package:le_comptoir/depot_associations.dart';
import 'package:le_comptoir/ecran_import.dart';
import 'package:le_comptoir/evenement.dart' show dateIso;
import 'package:le_comptoir/gymnase.dart' show ecrireLienAssociation;
import 'package:le_comptoir/previsions.dart';
import 'package:le_comptoir/main.dart' show LeComptoir;
import 'package:le_comptoir/partage.dart' show navigatorCle;
import 'package:le_comptoir/ecran_racine.dart';
import 'package:le_comptoir/import_classeur.dart';

import 'outils.dart';
import 'zz_verif_octets.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(initialiser);

  Future<void> pomper(WidgetTester t, int ms) async {
    for (var i = 0; i < ms / 100; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> cap(WidgetTester t, String nom, {int ms = 7000}) async {
    debugPrint('CAP:$nom');
    await pomper(t, ms);
  }

  Finder pref(String p) => find.byWidgetPredicate(
      (w) => w.key is ValueKey<String> && (w.key! as ValueKey<String>).value.startsWith(p));

  Future<void> defiler(WidgetTester t, Finder cible) async {
    final defil = find.byType(Scrollable).first;
    for (final sens in [-300.0, 300.0]) {
      for (var i = 0; i < 40 && cible.evaluate().isEmpty; i++) {
        await t.drag(defil, Offset(0, sens));
        await t.pump(const Duration(milliseconds: 50));
      }
    }
  }

  Future<void> centrer(WidgetTester t, Finder f, {double alignement = 0.3}) async {
    await defiler(t, f);
    await t.pump(const Duration(milliseconds: 300));
    Scrollable.ensureVisible(t.element(f.first),
        alignment: alignement, duration: const Duration(milliseconds: 200));
    await pomper(t, 1000);
  }

  Future<void> toucherF(WidgetTester t, Finder f) async {
    await defiler(t, f);
    await t.ensureVisible(f.first);
    await t.pump(const Duration(milliseconds: 300));
    await t.tap(f.first);
    await t.pump(const Duration(milliseconds: 500));
  }

  void texteDe(String etiquette, Finder f, WidgetTester t) {
    final textes = t
        .widgetList<Text>(find.descendant(of: f, matching: find.byType(Text)))
        .map((x) => x.data ?? '')
        .join(' | ');
    debugPrint('LOG[$etiquette] $textes');
  }

  Future<void> etatPrevision(WidgetTester t, String quand) async {
    await defiler(t, pref('total_'));
    await pomper(t, 500);
    final totaux = pref('total_').evaluate().map((e) => (e.widget as Text).data).join(', ');
    final src = find.byKey(const Key('source_bandeau')).evaluate().isEmpty
        ? '(bandeau hors ecran)'
        : (find.byKey(const Key('source_bandeau')).evaluate().first.widget as Text).data;
    final lignes = pref('source_').evaluate().map((e) => (e.widget as Text).data).toSet().join(' / ');
    debugPrint('LOG[prevision $quand] $src ; lignes: $lignes ; totaux: $totaux');
  }

  Future<void> changerDeSession(
      WidgetTester t, Future<void> Function() connexion) async {
    await t.pumpWidget(const SizedBox());
    await FirebaseAuth.instance.signOut();
    await connexion();
  }

  testWidgets('verification lot A', (tester) async {
    final db = FirebaseFirestore.instance;
    final auth = FirebaseAuth.instance;
    await auth.signOut();

    var compteur = 0;
    Future<void> depart() async {
      compteur++;
      await ouvrir(tester, 'chef_v$compteur', googleAnnule);
      await attendre(tester, find.byKey(const Key('nom')));
      await pomper(tester, 1500);
    }

    Future<void> avant() async {
      await pomper(tester, 2000);
      if (find.byKey(const Key('tache_prevision')).evaluate().isEmpty &&
          find.byKey(const Key('onglet_avant')).evaluate().isNotEmpty) {
        await toucherF(tester, find.byKey(const Key('onglet_avant')));
      }
      await attendre(tester, find.byKey(const Key('tache_prevision')));
    }

    const voulus = {'critere-5', 'courses', 'ouvrir'};
    Future<void> etape(String nom, Future<void> Function() corps) async {
      if (!voulus.contains(nom)) return;
      debugPrint('ETAPE_DEBUT:$nom');
      try {
        await corps();
        debugPrint('ETAPE_OK:$nom');
      } catch (e, st) {
        tester.takeException();
        debugPrint('ETAPE_ECHEC:$nom: ${e.toString().split('\n').first} @@ '
            '${st.toString().split('\n').take(6).join(' || ')}');
      }
    }

    // ---------------- PrÃ©paration des donnÃ©es ----------------
    await ouvrir(tester, 'chef0', fauxGoogle('chef_verif_lot_a'));
    await creerAssociationParLInterface(tester, nom: 'Club Test', prenom: 'Chef');
    final code = texte(tester, 'code');
    final chefUid = auth.currentUser!.uid;
    final assoId =
        (await db.collection('users').doc(chefUid).get()).data()!['assoId'] as String;
    final depotAsso = DepotAssociations(db);
    final menus = depotAsso.menus(assoId);
    final octets = base64Decode(classeurClubBase64);
    final lu = lireClasseur(octets);
    debugPrint('LOG[classeur] produits=${lu.produits.length} '
        'avec recette=${lu.produits.where((p) => p.fiche.ingredients.isNotEmpty).length} '
        'recettes=${lu.produits.where((p) => p.fiche.ingredients.isNotEmpty).map((p) => p.nom).join('/')} '
        'erreurs=${lu.erreurs.length}');
    final menuId = await menus.creerMenu('Les DiscjonctÃ©s');
    for (final p in lu.produits) {
      await menus.ajouterProduit(menuId,
          nom: p.nom, prixCentimes: p.prixCentimes, fiche: p.fiche);
    }
    await menus.ajouterProduit(menuId,
        nom: 'Tarte',
        prixCentimes: 250,
        fiche: const FicheProduit(type: 'part', partsParEntier: 8, conso: 0.3));
    final depotEv = depotAsso.evenements(assoId);
    final evt = await depotEv.creerEvenement(
        nom: 'Tournoi 2026',
        date: dateIso(DateTime.now()),
        menuId: menuId,
        modes: ['especes', 'carte'],
        gymnases: ['Gymnase 1', 'Gymnase 2']);
    await db.waitForPendingWrites();
    final gymnases = await depotEv.suivreGymnases(evt).first;
    for (final g in gymnases) {
      await depotEv.definirPersonnes(evt, g.id, g.nom == 'Gymnase 1' ? 80 : 60);
    }
    await depotEv.definirJours(evt, 2);
    final produits = await depotEv.suivreProduits(evt).first;
    for (final g in gymnases) {
      for (final p in produits) {
        final q = p.fiche.type == 'litre' ? 24 : p.fiche.type == 'part' ? 16 : 10;
        await depotEv.definirStock(evt, g.id, p.id, q);
      }
    }
    // Une rÃ©fÃ©rence d'un classeur, pour Â« D'aprÃ¨s une source Â».
    await depotEv.appliquerImport(
        evt,
        PlanImport(
          stocks: const [],
          references: [
            ReferenceImportee(
                id: 'tournoi-2025-excel',
                nom: 'Tournoi 2025 (Excel)',
                lignes: [for (final p in produits.take(6)) LigneReference(p.nom, 3.0)]),
          ],
          ignorees: const [],
          erreurs: const [],
          menuIgnore: false,
        ));
    await db.waitForPendingWrites();
    final base = listeParDefaut(
        produits: await depotEv.suivreProduits(evt).first,
        gymnases: await depotEv.suivreGymnases(evt).first,
        jours: joursParDefaut,
        stocks: const {});
    await depotEv.enregistrerListeCourses(evt, base);
    await db.waitForPendingWrites();

    // Membres : Gus (gestionnaire actif), Zed (en attente), Bea (bÃ©nÃ©vole).
    final uids = <String, String>{};
    for (final (email, prenom) in [
      ('gus.v@test.fr', 'Gus'),
      ('zed.v@test.fr', 'Zed'),
      ('bea.v@test.fr', 'Bea'),
    ]) {
      await changerDeSession(tester, () async {
        await auth.createUserWithEmailAndPassword(email: email, password: 'secret12');
      });
      uids[prenom] = auth.currentUser!.uid;
      await depotAsso.rejoindre(uid: uids[prenom]!, codeSaisi: code, prenom: prenom);
    }
    await changerDeSession(tester, () async {
      await auth.signInWithCredential((await fauxGoogle('chef_verif_lot_a')())!);
    });
    await depotAsso.nommerGestionnaire(assoId, uids['Gus']!);
    await depotAsso.nommerGestionnaire(assoId, uids['Zed']!);
    await changerDeSession(tester, () async {
      await auth.signInWithEmailAndPassword(email: 'gus.v@test.fr', password: 'secret12');
      await auth.currentUser!.linkWithCredential((await fauxGoogle('gus_v_g')())!);
      await auth.currentUser!.getIdToken(true);
    });
    await depotAsso.activerGestionnaire(assoId, uids['Gus']!);
    await changerDeSession(tester, () async {
      await auth.signInWithCredential((await fauxGoogle('chef_verif_lot_a')())!);
    });
    debugPrint('PREPARATION_FINIE');

    // ---------------- ContrÃ´le 1 : arrivÃ©e ----------------
    await etape('controle-1', () async {
      await depart();
      await cap(tester, 'controle-1');
    });

    // ---------------- CritÃ¨re 7 : actualisÃ© ----------------
    await etape('critere-7', () async {
      await depart();
      await toucherF(tester, find.byKey(Key('evenement_$evt')));
      await attendre(tester, find.byKey(const Key('titre_evenement')));
      await pomper(tester, 3000);
      await cap(tester, 'critere-7');
    });

    // ---------------- CritÃ¨res 6 et 12 : prÃ©vision ----------------
    await etape('prevision', () async {
      await depart();
      await toucherF(tester, find.byKey(Key('evenement_$evt')));
      await avant();
      await toucherF(tester, find.byKey(const Key('tache_prevision')));
      await attendre(tester, find.byKey(const Key('bandeau_prevision')));
      await pomper(tester, 2500);
      await etatPrevision(tester, 'avant');
      await toucherF(tester, find.byKey(const Key('prevision_evenement_passe')));
      await attendre(tester, pref('choix_reference_'));
      await tester.tap(pref('choix_reference_').first);
      await pomper(tester, 1500);
      if (find.byKey(const Key('confirmer_prevision')).evaluate().isNotEmpty) {
        await tester.tap(find.byKey(const Key('confirmer_prevision')));
      }
      await pomper(tester, 3000);
      await etatPrevision(tester, 'apres source');
      await toucherF(tester, find.byKey(const Key('prevision_annuler_changement')));
      await pomper(tester, 1500);
      if (find.byKey(const Key('confirmer_prevision')).evaluate().isNotEmpty) {
        await tester.tap(find.byKey(const Key('confirmer_prevision')));
      }
      await pomper(tester, 3000);
      await etatPrevision(tester, 'apres annulation');
      await centrer(tester, pref('source_'), alignement: 0.2);
      await cap(tester, 'critere-6');
      await centrer(tester, find.byKey(const Key('titre_prevoit_vendre')), alignement: 0.1);
      await cap(tester, 'critere-12');
    });

    // ---------------- CritÃ¨re 1 : dÃ©part de l'import ----------------
    await etape('critere-1', () async {
      await depart();
      await toucherF(tester, find.byKey(const Key('extraction')));
      await attendre(tester, find.byKey(const Key('carte_import')));
      await pomper(tester, 1000);
      await toucherF(tester, find.byKey(const Key('importer')));
      await attendre(tester, find.byKey(const Key('import_assistant')));
      await cap(tester, 'critere-1');
    });

    // ---------------- CritÃ¨res 2 et 17 : import du classeur ----------------
    await etape('import', () async {
      await tester.pumpWidget(MaterialApp(
        home: EcranImport(
          sources: SourcesImport.depuis(
              menus: menus, evenements: depotEv, uid: chefUid, responsable: true),
          evenementId: evt,
          menuPropose: 'Les DiscjonctÃ©s',
          choisirClasseur: () async => octets,
        ),
      ));
      await assistantJusquAuResume(tester);
      await cap(tester, 'critere-17');
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -700));
      await pomper(tester, 800);
      await cap(tester, 'critere-2');
      await toucherCle(tester, 'appliquer_import_assistant');
      await attendre(tester, find.byKey(const Key('confirmation_import_assistant')));
      await db.waitForPendingWrites();
      final ms = await menus.suivreMenus().first;
      debugPrint('LOG[menus apres import] ${ms.map((m) => m.nom).join('/')}');
    });
    await etape('critere-2b', () async {
      await depart();
      await toucherF(tester, find.byKey(Key('evenement_$evt')));
      await avant();
      await toucherF(tester, find.byKey(const Key('tache_prevision')));
      await attendre(tester, find.byKey(const Key('bandeau_prevision')));
      await pomper(tester, 2500);
      await etatPrevision(tester, 'apres import');
      await centrer(tester, find.byKey(const Key('bandeau_prevision')), alignement: 0.1);
      await cap(tester, 'critere-2b');
    });

    await etape('ouvrir', () async {
      await depotEv.ouvrirEvenement(evt);
      await db.waitForPendingWrites();
    });

    // ---------------- CritÃ¨res 4, 16c, contrÃ´le 2 : ajout produit et caisse ----------------
    await etape('critere-4', () async {
      await depart();
      await toucherF(tester, find.byKey(Key('evenement_$evt')));
      await attendre(tester, find.byKey(const Key('voir_produits')));
      await toucherF(tester, find.byKey(const Key('voir_produits')));
      await attendre(tester, find.byKey(const Key('ajouter_produit_evenement')));
      await toucherF(tester, find.byKey(const Key('ajouter_produit_evenement')));
      await attendre(tester, find.byKey(const Key('nom_produit')));
      await tester.enterText(find.byKey(const Key('nom_produit')), 'Brownie');
      await tester.enterText(find.byKey(const Key('prix_produit')), '2,50');
      await tester.enterText(find.byKey(const Key('conso_produit')), '1');
      await toucherF(tester, find.byKey(const Key('valider_produit')));
      await attendre(tester, find.byKey(const Key('message_ajout_produit')));
      await db.waitForPendingWrites();
      await depart();
      await toucherF(tester, find.byKey(Key('evenement_$evt')));
      await attendre(tester, pref('ouvrir_caisse_'));
      await toucherF(tester, pref('ouvrir_caisse_'));
      await attendre(tester, find.byKey(const Key('recap_caisse')));
      await pomper(tester, 2500);
      await centrer(tester, find.text('Brownie'), alignement: 0.5);
      await cap(tester, 'critere-4');
      if (pref('unites_').evaluate().isNotEmpty) {
        await centrer(tester, pref('unites_'), alignement: 0.4);
        await cap(tester, 'critere-16c');
      } else {
        debugPrint('LOG[caisse] aucune ligne unites_ visible');
      }
      await centrer(tester, find.text('Brownie'), alignement: 0.5);
      await tester.tap(find.text('Brownie').first);
      await pomper(tester, 500);
      await tester.tap(find.byKey(const Key('encaisser_especes')));
      await pomper(tester, 2500);
      await cap(tester, 'controle-2');
    });

    // ---------------- CritÃ¨re 5 : produit dans le menu ----------------
    await etape('critere-5', () async {
      await depart();
      await attendre(tester, find.byKey(const Key('menus')));
      await toucherF(tester, find.byKey(const Key('menus')));
      await attendre(tester, find.text('Les DiscjonctÃ©s'));
      await toucherF(tester, find.text('Les DiscjonctÃ©s'));
      await pomper(tester, 2500);
      for (final e in pref('entete_famille_').evaluate().toList()) {
        await tester.tap(find.byWidget(e.widget).first);
        await pomper(tester, 300);
      }
      await attendre(tester, find.text('Brownie'));
      await centrer(tester, find.text('Brownie'), alignement: 0.5);
      await cap(tester, 'critere-5');
    });

    // ---------------- CritÃ¨res 9, 10, 11 : Courses ----------------
    await etape('courses', () async {
      await depart();
      await toucherF(tester, find.byKey(Key('evenement_$evt')));
      await avant();
      await toucherF(tester, find.byKey(const Key('tache_prevision')));
      await attendre(tester, find.byKey(const Key('bandeau_prevision')));
      await pomper(tester, 2000);
      await defiler(tester, pref('coche_'));
      final cases = pref('coche_').evaluate().map((e) => e.widget).toList();
      for (final w in cases.take(8)) {
        await tester.tap(find.byWidget(w).first);
        await pomper(tester, 400);
      }
      for (final e in pref('qte_').evaluate().toList().take(8)) {
        await tester.enterText(find.byWidget(e.widget).first, '60');
        await pomper(tester, 300);
      }
      await pomper(tester, 2500);
      debugPrint('LOG[quantites] cases=${cases.length} qte=${pref('qte_').evaluate().length}');
      await centrer(tester, pref('qte_'), alignement: 0.3);
      await cap(tester, 'critere-12b');
      await toucherF(tester, find.byKey(const Key('prevision_vers_courses')));
      await attendre(tester, find.byKey(const Key('etat_courses')));
      await pomper(tester, 3000);
      await cap(tester, 'critere-9');
      debugPrint('LOG[courses] quantites_produits present='
          '${find.byKey(const Key('quantites_produits')).evaluate().isNotEmpty} '
          'champs reste_ = ${pref('reste_').evaluate().length} '
          'en_stock=${pref('en_stock_').evaluate().length} cases=${pref('case_').evaluate().length}');
      await attendre(tester, pref('en_stock_'));
      await centrer(tester, pref('en_stock_'), alignement: 0.35);
      await cap(tester, 'critere-10');
      await toucherF(tester, pref('case_'));
      await pomper(tester, 1500);
      await cap(tester, 'critere-11');
    });

    // ---------------- CritÃ¨re 16 : unitÃ©s ----------------
    await etape('critere-16', () async {
      await depart();
      await toucherF(tester, find.byKey(Key('evenement_$evt')));
      await avant();
      await toucherF(tester, find.byKey(const Key('voir_preparation')));
      await pomper(tester, 2500);
      for (final f in ['croques', 'boissons_chaudes', 'boissons_fraiches', 'snacks_fruits', 'fait_maison', 'autre']) {
        final cle = find.byKey(Key('entete_famille_$f'));
        if (cle.evaluate().isEmpty) continue;
        final avantN = find.byType(Text).evaluate().length;
        await tester.ensureVisible(cle.first);
        await tester.tap(cle.first);
        await pomper(tester, 500);
        if (find.byType(Text).evaluate().length < avantN) {
          await tester.tap(cle.first);
          await pomper(tester, 500);
        }
      }
      debugPrint('LOG[stock depart] unites_depart=${pref('unites_depart_').evaluate().length}');
      await centrer(tester, pref('unites_depart_'), alignement: 0.4);
      await cap(tester, 'critere-16');
    });
    await etape('critere-16b', () async {
      await depart();
      await toucherF(tester, find.byKey(Key('evenement_$evt')));
      await toucherF(tester, find.byKey(const Key('voir_gymnases')));
      await pomper(tester, 2500);
      await toucherF(tester, find.text('Gymnase 1'));
      await pomper(tester, 2500);
      for (final e in pref('entete_famille_').evaluate().toList()) {
        await tester.tap(find.byWidget(e.widget).first);
        await pomper(tester, 300);
      }
      if (find.textContaining(' verres').evaluate().isNotEmpty) {
        await centrer(tester, find.textContaining(' verres').first, alignement: 0.4);
      }
      await cap(tester, 'critere-16b');
    });
    await etape('critere-16e', () async {
      await depart();
      await toucherF(tester, find.byKey(Key('evenement_$evt')));
      await toucherF(tester, find.byKey(const Key('voir_bilan')));
      await pomper(tester, 3500);
      if (find.textContaining(' verres').evaluate().isNotEmpty) {
        await centrer(tester, find.textContaining(' verres').first, alignement: 0.4);
      }
      await cap(tester, 'critere-16e');
    });

    await etape('parametres-haut', () async {
      await depart();
      await toucherF(tester, find.byKey(const Key('parametres')));
      await attendre(tester, find.byKey(const Key('param_nom')));
      await pomper(tester, 3000);
      await cap(tester, 'critere-8-haut');
    });

    // ---------------- CritÃ¨res 8, 13, 14, 15 : ParamÃ¨tres ----------------
    await etape('parametres', () async {
      await depart();
      await toucherF(tester, find.byKey(const Key('parametres')));
      await attendre(tester, find.byKey(const Key('param_nom')));
      await attendre(tester, find.text('Membres (4)'));
      await pomper(tester, 2500);
      await centrer(tester, find.byKey(const Key('explication_qr_asso')), alignement: 0.15);
      await cap(tester, 'critere-15');
      await centrer(tester, find.byKey(Key('param_membre_${uids['Gus']}')), alignement: 0.2);
      await cap(tester, 'critere-13');
      await toucherF(tester, find.byKey(Key('param_changer_${uids['Bea']}')));
      await pomper(tester, 1500);
      await cap(tester, 'critere-8');
      Navigator.of(tester.element(find.byType(Scaffold).last)).pop();
      await pomper(tester, 1000);
      await toucherF(tester, find.byKey(const Key('qui_peut_quoi')));
      await pomper(tester, 1200);
      await centrer(tester, find.byKey(const Key('qui_peut_quoi')), alignement: 0.05);
      await cap(tester, 'critere-14');
    });

    // ---------------- CritÃ¨re 3 : enregistrer un fichier ----------------
    await etape('critere-3', () async {
      compteur++;
      await tester.pumpWidget(KeyedSubtree(
        key: Key('chef_c3_$compteur'),
        child: LeComptoir(
          navigatorKey: navigatorCle,
          accueil: EcranRacine(
            auth: FirebaseAuth.instance,
            depot: DepotAssociations(FirebaseFirestore.instance),
            fournisseurGoogle: googleAnnule,
          ),
        ),
      ));
      await attendre(tester, find.byKey(const Key('nom')));
      await pomper(tester, 1500);
      await toucherF(tester, find.byKey(const Key('extraction')));
      await attendre(tester, find.byKey(const Key('telecharger_modele_vierge')));
      await pomper(tester, 1000);
      await toucherF(tester, find.byKey(const Key('telecharger_modele_vierge')));
      await attendre(tester, find.byKey(const Key('choix_enregistrer')));
      await cap(tester, 'critere-3-feuille', ms: 5000);
      await tester.tap(find.byKey(const Key('choix_enregistrer')));
      await pomper(tester, 3000);
      await cap(tester, 'critere-3', ms: 6000);
      final conf = find.textContaining('Fichier enregistrÃ©');
      for (var i = 0; i < 1200 && conf.evaluate().isEmpty; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      debugPrint('LOG[enregistrement] confirmation=${conf.evaluate().isNotEmpty}');
      await pomper(tester, 2000);
    });

    // ---------------- CritÃ¨re 15 : bÃ©nÃ©vole et second tÃ©lÃ©phone ----------------
    await etape('benevole', () async {
      await changerDeSession(tester, () async {
        await auth.signInWithEmailAndPassword(email: 'bea.v@test.fr', password: 'secret12');
      });
      await ouvrir(tester, 'bea1', googleAnnule);
      await attendre(tester, find.byKey(const Key('nom')));
      await pomper(tester, 2000);
      debugPrint('LOG[benevole] extraction=${find.byKey(const Key('extraction')).evaluate().isNotEmpty} '
          'menus=${find.byKey(const Key('menus')).evaluate().isNotEmpty} '
          'parametres=${find.byKey(const Key('parametres')).evaluate().isNotEmpty} '
          'qr=${find.byKey(const Key('explication_qr_asso')).evaluate().isNotEmpty}');
      await cap(tester, 'critere-15b');
      await toucherF(tester, find.byKey(const Key('parametres')));
      await pomper(tester, 3000);
      debugPrint('LOG[benevole parametres] qr=${find.byKey(const Key('explication_qr_asso')).evaluate().isNotEmpty} '
          'membres=${find.textContaining('Membres').evaluate().isNotEmpty} '
          'param_nom=${find.byKey(const Key('param_nom')).evaluate().isNotEmpty}');
      await cap(tester, 'critere-15d');
    });
    await etape('second-telephone', () async {
      await changerDeSession(tester, () async {
        await auth.createUserWithEmailAndPassword(
            email: 'tel2.${DateTime.now().millisecondsSinceEpoch}@test.fr', password: 'secret12');
      });
      await ouvrir(tester, 'tel2', googleAnnule,
          lecteurQr: (_) async => ecrireLienAssociation(code));
      await attendre(tester, find.byKey(const Key('scanner_qr')));
      await toucherF(tester, find.byKey(const Key('scanner_qr')));
      await attendre(tester, find.byKey(const Key('prenom_qr')));
      await tester.enterText(find.byKey(const Key('prenom_qr')), 'Tel2');
      await tester.tap(find.byKey(const Key('valider_prenom_qr')));
      await attendre(tester, find.byKey(const Key('nom')));
      await pomper(tester, 2500);
      final doc = await db
          .collection('associations/$assoId/membres')
          .doc(auth.currentUser!.uid)
          .get(const GetOptions(source: Source.server));
      debugPrint('LOG[second telephone] role=${doc.data()?['role']} '
          'extraction=${find.byKey(const Key('extraction')).evaluate().isNotEmpty}');
      await cap(tester, 'critere-15c');
    });
    debugPrint('FIN_VERIF');
  });
}

