# CHANGELOG — Le Comptoir

## 2026-11-28 — Statuts à jour (chantier final, étape 1)
- Missions « Retours du terrain », « Stock et courses » et « C1 » closes le 16/11 (mention de Kinder, fiche de Le_Comptoir, commit d884b61) ; ligne PHASE corrigée ; ligne « Publié » ajoutée en section 1.

## 13/11/2026 — Calcul du club, V8 : page de l'article en cinq cartes
- La boîte de dialogue de l'article devient une page entière en cinq cartes (Identité, Mesure, Composition, Provenance et rayon, Consommation habituelle) ; « Enregistrer » principal, « Supprimer » en brique avec confirmation ; aucun champ ne se chevauche à 360 px ; mêmes données enregistrées. 656 tests verts.

## 13/11/2026 — Calcul du club, V7 : simulation complète du tournoi
- Parcours `integration_test/parcours_tournoi_simule_test.dart` sur émulateur : import du classeur du club, quantités prévues égales à celles du classeur d'origine (108 comparaisons, aucun écart), stock de départ et deux séries de courses (rien de racheté en stock), 203 ventes sur 4 caisses et 2 jours (annulations, rupture, caisse clôturée de force), bilan égal à la somme des ventes (3 406,00 €) et résultat juste (2 912,75 €). 649 tests verts.

## 12/11/2026 — Calcul du club, V6 : ingrédients et emballages en stock dans la Préparation
- La carte « Stock de départ » gagne un bloc « Ingrédients et emballages » (tout l'événement, unité de chaque article) : même chiffre que « En stock » des Courses, saisi à un endroit et vu à l'autre. Aucun calcul des courses modifié. 642 tests verts.

## 12/11/2026 — Calcul du club, V5 : feuilles Repas et Groupes du classeur
- Le modèle, l'export d'un tournoi et l'assistant d'import gagnent les feuilles « Repas » et « Groupes » (résumé avant écriture : jours, gymnases, groupes, produits ; gymnase ou produit introuvable listé et ignoré ; classeur sans ces feuilles importé comme avant ; l'import range l'état d'avant dans « Annuler ce changement »). `recette/classeur-notre-club.xlsx` porte les repas et les groupes de l'an dernier (Dimanche = bloc Dimanche, décision de Kinder), sans aucun nom. Relevé des écarts dans PLAN_STOCK_COURSES.md. 638 tests verts ; preuve réelle (N2) à lancer.

## 12/11/2026 — Calcul du club, V4 : groupes dans la Prévision
- Zone « Groupes du club » : une carte par groupe (pourcentage de chaque jour, produits et parts de chaque jour, quantité prévue par jour sous le produit, pastille « 100 % » verte ou écart en ocre) ; créer, renommer, supprimer, ranger un produit (un seul groupe par produit). « Annuler ce changement » couvre aussi les groupes (champ facultatif `groupes`, règles déployées). 616 tests, 276 tests de règles.

## 12/11/2026 — Calcul du club, V3 : repas jour par jour dans la Préparation
- Carte « Personnes et durée » : bouton « Détailler par jour (méthode du club) », une carte par jour, par gymnase les trois catégories (midi et soir) et le total du jour ; la Prévision et les Courses suivent le calcul du club quand les repas sont détaillés et que le produit est dans un groupe, sinon l'ancien calcul, inchangé. 593 tests verts.

## 12/11/2026 — Calcul du club, V2 : enregistrement et règles
- Repas par gymnase, jour et catégorie, et groupes du club : deux documents `calcul_club/repas` et `calcul_club/groupes` dans l'événement, mêmes droits que la prévision (gestion complète, préparation ou cours) ; un bénévole ne lit ni n'écrit. Aucun événement existant modifié. 573 tests, 274 tests de règles, règles déployées (accord donné pour la mission).

## 12/11/2026 — Calcul du club, V1 : logique du calcul (1.6.0)
- `lib/calcul_club.dart` : repas par gymnase et par jour (3 catégories, midi et soir), quantité = Σ jours (repas × % du groupe × part du produit ce jour), un seul arrondi haut par gymnase, parts ≠ 100 % signalées sans correction. Aucun fichier existant modifié : l'ancien calcul est intact. Test sur les chiffres du classeur d'origine (croque standard 33,32 / 36,4 / 39,48 / 33,88). N1 : analyse sans problème, 566 tests verts.

## 12/11/2026 — Mission « Calcul du club » : départ anticipé (écart à R29, décision de Kinder)
- Le chantier de la 1.6.0 démarre pendant la clôture du lot A, dans un second dossier (`Le_Comptoir_calcul_club`, branche `claude/calcul-club`) ; conditions (émulateur partagé, reprise des corrections du lot A avant V6 et V9, fusion après le lot A) et prompt en PLAN_STOCK_COURSES.md 19.5, qui remplace 19.4.

## 12/11/2026 — Mission « Calcul du club » (version 1.6.0) : Plan prêt (validé par Kinder le 12/11/2026)
- Kinder avance au week-end les points 4, 6 et 8 de « Clôture du tournoi » et la simulation complète sur les chiffres de l'an dernier. Phase 2 : sept questions tranchées (garde-fou de version, méthode du club, événements existants, groupes dans la Prévision, ingrédients en Préparation, article en cinq cartes, feuilles Repas et Groupes, simulation à quatre preuves).
- Décisions 85 à 92 figées (section 6 de PROJET_CONTEXTE.md) ; plan V1 à V9, critères, niveaux de preuve et prompt de la session mère en section 19 de PLAN_STOCK_COURSES.md. Constat : les parts des produits varient aussi d'un jour à l'autre dans le classeur d'origine.
- Branche de cadrage `claude/cadrage-calcul-club`. Aucun code modifié.

## 12/11/2026 — Lot A, A10 : N3 de clôture
- N3 (suite d'intégration complète, 12/11/2026) : tout vert sauf les rouges connus (`evenements_test`, `menus_test`, `images_test`) ; `parcours_ergonomie_test` fige sur ce poste (rouge connu à captures), `parcours_retours_terrain_test` non rejoué (idem). `parcours_mission_test` (arrêt du N3 du 11/11) rejoué : vert. Rouges nouveaux, tous des parcours périmés : `courses_test`, `chantier_complet_test` (les quantités sont en Préparation : assistant `versPrevision` corrigé, onglet Pendant pour lire le bilan), `clotures_test` (échec en cascade, vert au rejeu). Aucune assertion affaiblie. Parcours du QR de l'association non prouvé (deux échecs, décision de Kinder : N1).

## 12/11/2026 — Lot A, A3 : classeur du club avec menu et recettes
- `recette/classeur-notre-club.xlsx` : feuille Menu (19 produits, prix 2024 du club à vérifier) et Recettes (4 croques, d'après le classeur d'origine) remplies ; importé par l'assistant dans une association dont le menu s'appelle « Les Discjonctés » : menu repris sans modification, aucun doublon, consommations égales au relevé (N2 vert). Parcours des Courses adaptés au déplacement des quantités en Préparation (à rejouer au N3). Relevé A3 dans PLAN_STOCK_COURSES.md.

## 12/11/2026 — Lot A, A8 : Courses, « En stock », cocher ≠ valider, quantités en Préparation
- « Il reste » devient « En stock : n [unité] » avec un bouton « Modifier » (la saisie est gardée) ; cocher un article n'a aucun effet sur le stock, seul « Valider les courses (n / m cochés) » ouvre la validation ; « Quantités par produit » quitte les Courses pour la Préparation (écran Prévision, « Ce qu'on prévoit de vendre »), mêmes données et mêmes calculs, les Courses suivent en direct. Aucun calcul, règle ni dépendance. Tests : 549.

## 12/11/2026 — Lot A, A9 : unités affichées à côté de chaque stock
- Sous chaque stock (Stock de départ, Gymnases et stock, caisse, Courses, Bilan) : l'unité d'achat et l'unité de vente (« 6 L · 24 verres », « 2 gâteaux · 16 parts »), unité de vente seule si la fiche est incomplète. Affichage seulement : aucun calcul, aucune écriture ni règle. Tests : 542.

## 12/11/2026 — Lot A, A7 : badges de rôle, « Qui peut quoi » en cartes, QR de l'association
- Un badge de couleur par rôle (responsable, gestionnaire, en attente, bénévole), identique partout ; « Qui peut quoi » = une carte par rôle avec puces ; QR de l'association dans la carte « Association et code » (responsable seul), scanné = entrée comme bénévole sans ouvrir d'événement (liens de gymnase inchangés, titre « Rejoindre l'association »). Droits et règles inchangés, aucune dépendance. Preuve : N1 ; parcours Android non prouvé (deux échecs du test), N1 gardé sur décision de Kinder, critère 8 revu à la vérification finale.

## 12/11/2026 — Lot A, A2 : assistant d'import, menu de même nom
- Un classeur dont les feuilles Menu et Recettes sont remplies, importé avec un menu de même nom déjà dans l'association : aucun menu créé, aucune recette écrite, menu existant intact ; le résumé dit que les recettes du classeur ne sont pas reprises (une phrase ajoutée). Tests : 523, analyse sans erreur.

## 12/11/2026 — Lot A : reprise, état réel (validée par Kinder le 12/11/2026)
- T1 à T8 avaient été faites le 11/11/2026 sur le PC, sur une branche jamais envoyée en ligne ; le plan complet du 12/11/2026 les croyait non livrées. Travail envoyé en ligne et joint au plan sur la branche `claude/lot-a-tournoi` ; parcours adaptés pendant le N3 enregistrés.
- PLAN_STOCK_COURSES.md : cadrages T1 à T8, relevé T3 et texte de vérification T9 replacés en section 16 (ils étaient en section 13) ; suivi du lot A rempli pour A1, A4, A5, A6 ; 18.7 = ce qui reste (A2 et A3 : décision 84 ; A7 : badges, cartes par rôle, QR ; A9 entière ; A8 : décision 82 ; A10) ; 18.8 = prompt de reprise de la session mère (remplace 18.6).
- Branches : `comptoir-app-refinement-cnuyb4` supprimée (déjà fusionnée) ; `doc-stock-management-dhutbe` archivée en `archive/doc-stock-management` (note du 01/11/2026 reprise depuis par « Préparer l'événement »).
- Aucun code modifié.

## 12/11/2026 — Lot A (« Prêt pour le tournoi » élargi) : Plan prêt
- Phase 2 du plan complet : découpage lot A (avant le tournoi) / lot B (après) validé ; le classeur du club garde menu et recettes ; « Quantités par produit » passe en Préparation ; QR de l'association pour la gestion seule ; « Il reste » affiché avec un bouton « Modifier » (constat : il porte les restes d'ingrédients, saisis nulle part ailleurs).
- Décisions 80 à 84 figées (QR de l'association, badges de rôle, Courses, unités affichées, classeur du club) et critères du lot A A1 à A10 validés par Kinder (PLAN_STOCK_COURSES.md 18.5).
- Prompt de la session mère du lot A en 18.6 (remplace celui de la section 16) ; le chantier se mène dans une conversation neuve, sur la branche `claude/lot-a-tournoi`, après fusion de cette branche de cadrage dans main.

## 12/11/2026 — Plan complet fusionné proposé (section 18, à valider)
- Fusion de T1 à T9 et des douze points de la note « Clôture du tournoi » en deux lots : A avant le tournoi (affichage et rangement seulement), B après (calculs, modèle de comptes, simulation). Constat : aucune étape T1 à T9 livrée. Rien de figé.

## 11/11/2026 — Mission « Clôture du tournoi » : note de cadrage (phase 1, rien de figé)
- Douze retours de Kinder (soir du 11/11/2026, capture de l'écran Produit « Croque tartiflette » et deux classeurs : `classeur-notre-club.xlsx` produit par l'application, `Nouvelle_feuille_2.xlsx` original du club) consignés dans PLAN_STOCK_COURSES.md section 17, avec le constat dans le code pour chacun : QR code de l'association jamais affiché (seul le QR d'un gymnase existe), un seul association par téléphone, rôles en texte brut dans Paramètres, effectifs par catégorie, par jour et par gymnase absents du classeur (53 / 60 personnes seulement, chiffres introuvables dans l'original), menu et recettes vides dans le classeur du club, stock sans unité ni verres / parts, écran article en boîte de dialogue chevauchée, champ « Il reste » modifiable dans les Courses, bloc « Quantités par produit » mal placé, case à cocher confondue avec la validation de la série.
- Relevé du classeur d'origine (équipes, bénévoles, pourcentages par jour, conditionnements d'achat, achats 2024 / 2025 avec retours de terrain) et scénario de la simulation de clôture sur émulateur (2 gymnases, 2 jours, 4 caisses, courses et ventes fictives, bilan financier).
- Note validée par Kinder le 12/11/2026 (phase 1 close, phase 2 à venir) ; capture rangée dans `recette/` (les classeurs restent hors dépôt : noms de bénévoles). Aucun code modifié, aucune décision figée, aucun critère validé. Constat : le suivi T1 à T9 de « Prêt pour le tournoi » est vide dans le dépôt ; à vérifier avant de rouvrir T7 et T8.

## 11/11/2026 — Mission « Prêt pour le tournoi », T8 : page Courses en cartes
- Page Courses : bandeau résumé (durée, personnes, coût cumulé), réglages, rayons (repliables, compteur cochés/total) et quantités en cartes, actions (Ajouter une ligne, Enregistrer ou partager, Saisir ce que j'ai acheté) fixées en bas. Présentation seulement : calculs, règles, boutons inchangés. Captures avant/après dans `audit_front/tournoi/`. Tests : 520.

## 11/11/2026 — Mission « Prêt pour le tournoi », T7 : Paramètres en cartes
- Paramètres rangés en cartes (Mon compte, Association et code, Membres, Qui peut quoi repliable, Zone dangereuse) ; badge de statut par membre ; pour le responsable, « Changer le statut » (bénévole, gestionnaire, retirer de l'association) avec confirmation ; gestionnaire : liste sans action ; bénévole : pas de liste. Droits et règles inchangés. Tests : 513.

## 11/11/2026 — Mission « Prêt pour le tournoi », T6 : heure de la dernière actualisation
- Une ligne « Actualisé le JJ/MM à HH:MM » sous le titre des écrans actualisables (association, événement, caisses en direct, stock, bilan), mise à jour après un glisser vers le bas réussi, inchangée hors réseau (le message hors réseau s'affiche). Composant partagé, aucune relecture ajoutée, aucune règle. Tests : 503.

## 11/11/2026 — Mission « Prêt pour le tournoi », T5 : annuler un changement de source
- Prévision : « Annuler ce changement » remet exactement les chiffres d'avant le dernier changement de source (corrections à la main comprises), lisible aussi sur un autre téléphone ; une seule annulation (la dernière) ; « Revenir au menu » inchangé et efface l'annulation en attente. Nouveau document d'annulation côté serveur : règles déployées le 11/11/2026 (accord donné pour la mission), suppression de l'association mise à jour. Tests : 500 de logique et d'écrans, 266 de règles.

## 11/11/2026 — Mission « Prêt pour le tournoi », T4 : ajouter un produit
- Bouton « Ajouter un produit » dans « Produits et images » (événement en préparation ou en cours, jamais clôturé) : le produit est créé dans l'événement et dans le menu d'origine en un seul lot (si le menu est introuvable ou plein, ajout à l'événement seulement, avec un message) ; nom en double refusé ; noms et prix existants inchangés. Visible en stock de départ, prévision, courses et caisse. Règles d'accès inchangées (6 tests de règles ajoutés, bénévole refusé). Tests : 491 de logique et d'écrans, 261 de règles, parcours Android vert.

## 11/11/2026 — Mission « Prêt pour le tournoi », T3 : classeur du club
- `recette/classeur-notre-club.xlsx` produit d'après l'historique de l'an passé : menu vide (le menu du week-end existe déjà), historique repris, stock de départ prêt à remplir (2 gymnases × 19 produits). Importé par l'assistant sur émulateur sans erreur ; consommations égales au relevé (section « Relevé T3 » du plan). Piège : un classeur refait avec openpyxl doit réécrire ses liens internes en relatif, sinon l'application le juge illisible.

## 11/11/2026 — Mission « Prêt pour le tournoi », T2 : assistant d'import unique
- Une carte « Importer » dans « Extraction et modèle » : départ (modèle ou classeur), menu (créé, ou menu existant de même nom repris sans modification), anciens tournois en références de prévision, tournoi en préparation facultatif (stock par noms, prévision réglée), résumé complet avant écriture. « Importer un menu » et « Importer un classeur » y renvoient ; réservé à la gestion ; ancien format de classeur toujours lu. Aucune dépendance, règles inchangées. Tests : 486 de logique et d'écrans, parcours Android vert.

## 11/11/2026 — Mission « Prêt pour le tournoi », T1 : enregistrer sur le téléphone
- Tout fichier produit (modèle, données de l'association, export, comparateur, classeur, liste de courses) propose « Enregistrer sur le téléphone » (choix du dossier, annulation sans erreur) et « Partager ». Aucune dépendance ajoutée. Tests : 471 de logique et d'écrans, parcours Android vert (le clic du sélecteur système est fait à la main par adb).

## 11/11/2026 — Mission « Prêt pour le tournoi » : Plan prêt
- Huit retours de Kinder avant le tournoi du week-end : partage au lieu de téléchargement, classeur du club pour l'association test, Paramètres non rangés, pas de retour en arrière après une source de prévision, page Courses non rangée, pas d'ajout de produit depuis « Produits et images », heure de la dernière actualisation, import dispersé.
- Décisions 75 à 79 validées par Kinder : enregistrer ou partager chaque fichier ; un seul import, par un assistant dans « Extraction et modèle » (modifie la décision 72 pour l'import) ; ajout d'un produit à un événement en préparation ou en cours, repris dans le menu (modifie la décision 13, nom et prix existants toujours figés) ; annulation d'un changement de source ; heure de la dernière actualisation ; Paramètres et Courses en cartes.
- Plan T1 à T9, critères et niveaux de preuve validés par Kinder (PLAN_STOCK_COURSES.md section 16), avec le prompt de lancement de la session mère. La mission passe devant « Banc d'essai » ; pas de banc dans cette mission (écart assumé par Kinder), N3 par la suite actuelle.

## 11/11/2026 — Méthode v7.2 : statuts remis à jour
- « Retours du terrain » repasse en « En attente de ma capture » : sous la v7.2 (R11), la fusion peut précéder le test final, mais seule la capture de Kinder ferme la mission. Nouvelle mission « Banc d'essai » en attente (4), avec son critère de fin (durées relevées par le banc comparées aux 7 à 8 heures de « Retours du terrain »).

## 11/11/2026 — Mission « Retours du terrain » close et fusionnée
- Fusionnée dans `main` sur accord écrit de Kinder (« tu peux fusionner »), après la vérification par une autre IA ; le test final de Kinder avec l'APK 1.4.0 n'est pas consigné (écart à R11 assumé par Kinder). Branche supprimée après fusion.

## 11/11/2026 — Mission « Retours du terrain » : vérification par une autre IA
- Critères 1 à 4 réussis à l'écran, contrôle rapide réussi, aucun défaut visuel (captures du vérificateur, hors dépôt). Remise réelle des trois classeurs à la feuille de partage d'Android vue. Réserves : coût et résultat du comparateur non vus avec de vrais achats ; comparaison lente en version de développement. En attente : test et capture de Kinder avec l'APK 1.4.0, puis son accord de fusion.

## 11/11/2026 — Mission « Retours du terrain », F7 : clôture technique et résumé final
- Parcours automatique du critère de fin (`parcours_retours_terrain_test`) vert sur émulateur : deux téléphones, caisse sans message fantôme, ventes de l'autre téléphone, membres dans les Paramètres, Extraction et modèle, comparaison de deux tournois. Les captures y sont facultatives : sur l'émulateur du poste, la conversion de la surface en image fige les parcours qui photographient (constaté aussi sur `parcours_ergonomie_test`, rouge de ce fait, sans exception de code). Suite des parcours rejouée un à un : verts, sauf `evenements_test`, `menus_test`, `images_test` (déjà rouges avant la mission, libellés périmés) et ceux qui photographient. `google_test` adapté à la liste des membres déplacée. Version 1.4.0+5, APK de recette reconstruit. Graphify mis à jour.
- **Résumé de la mission (F1 à F7)** : l'avertissement de stock suit le ticket ; actualisation entre téléphones (un défaut corrigé : le bilan restait « provisoire ») et glisser vers le bas ; membres et droits dans les Paramètres avec note « Qui peut quoi » ; modèle générique sans marque avec exemples ; écran « Extraction et modèle » ; comparateur de deux tournois. 466 tests de logique et d'écrans, 255 tests de règles. Règles d'accès inchangées. Aucune dépendance ajoutée. Écart noté : F1 réalisée directement par la session mère.

## 11/11/2026 — Mission « Retours du terrain », F6 : comparateur d'événements
- Carte « Comparer deux tournois » : deux tournois clôturés côte à côte (personnes, jours, ventes, total, coût des courses, résultat), puis par produit retrouvé par son nom les quantités vendues et la consommation par personne et par jour avec l'écart (« — » si absent d'un côté), export Excel aux couleurs de l'application. Aucun nouveau calcul de bilan, aucune dépendance. Tests : 466, parcours Android vert.

## 11/11/2026 — Mission « Retours du terrain », F5 : écran « Extraction et modèle »
- Nouveau bouton « Extraction et modèle » à côté de « Menus » (responsable et gestionnaires seulement). Quatre cartes : modèle vierge, données de l'association (menu, recettes, prévision d'un menu choisi), export d'un tournoi clôturé (même classeur que l'onglet Après, limité aux gymnases de la personne), comparateur (désactivé jusqu'à F6). Aucune dépendance ajoutée. Tests : 456, 2 parcours Android verts.

## 11/11/2026 — Mission « Retours du terrain », F4 : modèle générique
- Plus aucune marque dans le modèle de menu ni dans le modèle Excel : Coca→Cola, Coca Zéro→Cola zéro, Fanta→Soda à l'orange, Ice Tea→Thé glacé, Oasis→Boisson fruitée, Mars/Twix/Snickers→Barre caramel / biscuitée / cacahuète. Prix, consommations, recettes, rayons et familles inchangés (testé). Chaque feuille du modèle vierge a une explication et un exemple rempli, jamais importé. Menus et événements existants inchangés. Tests : 452.

## 11/11/2026 — Mission « Retours du terrain », F3 : membres et droits dans les Paramètres
- Une seule liste des membres, dans les Paramètres (plus en bas de l'écran de l'association) : le responsable nomme, retire le statut de gestionnaire ou retire de l'association ; un gestionnaire voit la liste sans bouton ; un bénévole ne la voit pas. Note « Qui peut quoi ». Un test de règles confirme qu'un gestionnaire ne peut pas retirer un membre. Tests : 447, 255 de règles, 5 parcours Android verts. Constat : les parcours `evenements_test` et `menus_test` étaient déjà rouges sur `main` (libellés périmés depuis l'ergonomie), non corrigés ici.

## 11/11/2026 — Mission « Retours du terrain », F2 : actualisation entre téléphones
- Scénario reproduit sur deux téléphones simulés : 25 relevés sur 26 se mettaient déjà à jour seuls ; seul défaut, le bilan qui restait « provisoire » quand un autre téléphone clôturait l'événement : corrigé (le bilan suit l'événement en direct). « Glisser vers le bas pour actualiser » ajouté sur association, événement, caisses en direct, stock et bilan (relecture serveur ; hors réseau, message « Hors réseau : affichage des dernières données reçues »). Le geste relit les ventes des caisses visibles (quelques centaines de lectures sur un gros tournoi, jugé acceptable). Tests : 447, parcours dédié vert.

## 11/11/2026 — Mission « Retours du terrain », F1 : avertissement de stock
- Le message « Stock épuisé » suit le contenu du ticket : il s'affiche dès que la quantité au ticket atteint le stock, nomme tous les produits concernés et disparaît quand la ligne est retirée ; la vente n'est jamais bloquée. Tests : 440 de logique et d'écrans, analyse sans erreur. Écart signalé : cette étape, très courte, a été réalisée directement par la session mère et non par une sous-session (R13) ; les suivantes passent par des sous-sessions.

## 11/11/2026 — Mission « Ergonomie de la gestion » close
- Close et fusionnée dans `main` sur décision écrite de Kinder, **sans vérification par une autre IA** (le texte de vérification E9 de la section 14 n'a pas été passé) : écart à la méthode assumé par Kinder. Version 1.3.0. Le cadrage de « Retours du terrain » est fusionné avec elle ; c'est désormais la seule mission active.

## 11/11/2026 — Mission « Retours du terrain » : figeage et plan (phases 1 à 4)
- Retours de Kinder après l'usage réel d'une caisse sur deux téléphones : message « Stock épuisé » qui reste après le retrait de la ligne, liste des membres absente des Paramètres, pas d'actualisation entre deux téléphones, pas d'endroit unique pour le modèle, les extractions et la comparaison de tournois.
- Constats dans le code : défaut du message confirmé ; liste des membres réservée au responsable dans les Paramètres ; tous les écrans sont en direct (le défaut d'actualisation est à reproduire) ; modèle sans nom de club mais avec des marques.
- Décisions 68 à 74 et plan F1 à F7 avec leurs critères, validés par Kinder (PLAN_STOCK_COURSES.md section 15, prompt de lancement de la session mère inclus). Statut « Plan prêt » ; le chantier démarre après la clôture d'« Ergonomie de la gestion ». Branche `claude/cadrage-retours-terrain`, partie de `claude/ergonomie-gestion`.

## 10/11/2026 — Tri des projets (lot 6)
- Missions rangées : « Ergonomie de la gestion » seule active ; « Stock et courses » et « C1 » restent « En attente de ma capture » (checklist visuelle de Kinder sur la 1.3.0 : liste « À acheter » rangée par rayons, cases à cocher qui restent cochées, « Partager la liste » lisible, Stock par famille, rien de coupé) ; « Plan initial » (1), « Publication Play Store » (2) et « Menu, événement et courses » (3) « En attente (n°) » ; « Préparer l'événement » était déjà Close. Aucune branche touchée : `claude/ergonomie-gestion` (12 commits non fusionnés dans `main`) et `claude/comptoir-app-refinement-cnuyb4` (16 commits non envoyés) laissées telles quelles.

## 08/11/2026 — Mission « Ergonomie de la gestion », E9 : clôture, version 1.3.0
- Parcours automatique du critère de fin sur émulateur (`parcours_ergonomie_test.dart`) : tournoi, Avant « n sur 4 », stock par familles, personnes et durée, prévision vérifiée, courses par rayons, classeur Excel téléchargé et réimporté, ouverture, Pendant (épuisé à surveiller), clôture, Après. 12 captures « après » dans `audit_front/ergonomie/apres/`. Texte de vérification rangé dans le plan (section 14). APK de recette 1.3.0 reconstruit.
- **Résumé de la mission (E1 à E9)** : écran de l'événement en trois temps (Avant, Pendant, Après), produits rangés par familles, stock de départ par gymnase, personnes/durée et prévision en une page, courses par rayons avec cases partagées, stock pendant le tournoi rangé par urgence, classeur Excel mis en forme (six feuilles, volets figés, listes déroulantes). Règles d'accès déployées. Dépendance ajoutée : `archive` 3.6.1 (accord de Kinder).

## 08/11/2026 — Mission « Ergonomie de la gestion », E8 : classeur Excel
- Six feuilles dans l'ordre : Accueil, Menu, Recettes, Stock de départ, Historique, Courses (et Bilan à l'export), aux couleurs de l'application (bandeau, en-têtes, cases à remplir et cases calculées, largeurs), avec Famille et Rayon, un ingrédient par ligne dans Recettes, colonne calculée de consommation par personne et par jour dans l'Historique, volets figés et listes déroulantes (famille, type, provenance, rayon, unité). Les anciens classeurs restent importables ; le modèle relu redonne les mêmes produits, familles, recettes et rayons.
- Dépendance ajoutée avec l'accord de Kinder : `archive` 3.6.1 (version exacte, déjà présente par `excel`). Tests : 439 de logique et d'écrans, 6 parcours Android.

## 08/11/2026 — Mission « Ergonomie de la gestion », E7 : stock pendant le tournoi
- « Gymnases et stocks » : produits suivis rangés par urgence (épuisé, vide, stock bas, puis le reste), « + » direct, menu de ligne avec « Vide » et « Suivre / Ne plus suivre le stock », produits non suivis repliés sous une ligne qui les compte. Écran du bénévole inchangé. Tests : 434, 7 parcours Android.

## 08/11/2026 — Mission « Ergonomie de la gestion », E6 : courses par rayons
- Écran Courses refait pour le magasin : onglets « À acheter » / « Déjà acheté », articles par rayon, cases à cocher partagées en direct (ni stock ni coût touchés), réglages repliés, texte partagé par rayons ; « Saisir ce que j'ai acheté » ouvre la validation inchangée. Quantités inchangées.
- Règles : `articles` et `coches` de la liste (case pour un article absent refusée), déployées. Limite : vérification des articles réduite pour que 60 lignes libres passent sous 1000 expressions. Tests : 425, 254 de règles, 6 parcours Android.

## 08/11/2026 — Mission « Ergonomie de la gestion », E5 : Personnes et durée, Prévision
- Deux écrans courts remplacent la page Préparation (supprimée) : Personnes et durée ; Prévision (bandeau « 120 personnes × 2 jours », source modifiable, produits par familles, source colorée et total du tournoi, phrase sur le fait maison, « C'est vérifié »). Modèle et import Excel derrière le bouton « Excel » de l'onglet Avant. Tests : 417, 6 parcours Android.

## 08/11/2026 — Mission « Ergonomie de la gestion », E4 : écran Stock de départ
- Un onglet par gymnase avec compteur, familles repliables, − / + / clavier, « Repris », « Copier vers … » (sans écraser un produit rempli), « C'est fait ». Une quantité copiée perd la marque « Repris ». Tests : 430, parcours Android concernés.

## 08/11/2026 — Mission « Ergonomie de la gestion », E3 : tableau de bord en trois temps
- Pour la gestion : onglets Avant (4 tâches, « n sur 4 », case Matériel « bientôt »), Pendant (chiffres du jour, à surveiller avec ajout, accès stock, courses, caisses, bilan provisoire), Après (clôture, bilan, export) ; liste des produits sur « Produits et images » ; bénévole inchangé. Donnée `previsionVerifiee` (règle déployée). Tests : 424, 247 de règles, 19 parcours Android.

## 08/11/2026 — Mission « Ergonomie de la gestion », E2 : listes par familles et icônes
- Composant `lib/liste_familles.dart` (familles repliables, compteur, recherche) appliqué au Menu ; pastille de la couleur de la famille avec initiales quand l'icône n'est pas juste ; icône retirée aux barres de céréales. Tests : 408.

## 08/11/2026 — Mission « Ergonomie de la gestion », E1 : familles et rayons
- Six familles de produits et six rayons de courses (listes fixes, décisions 63 et 64) : choix de la famille dans la fiche produit, rayon de chaque ingrédient, du produit acheté tel quel et d'une ligne libre ; le menu modèle est classé. Un produit d'avant est rangé dans « Autre ».
- Règles d'accès : familles et rayons refusés hors liste, contrôle des ingrédients refait par blocs (marge des 1000 expressions conservée). Tests : 397 de logique et d'écrans, 241 de règles. Règles déployées le 08/11/2026.

## 07/11/2026 — Mission « Préparer l'événement » close
- Test sur téléphone fait et validé par Kinder ; branche `claude/preparation-evenement` fusionnée dans `main`, avec le cadrage de la mission « Ergonomie de la gestion », dont la réalisation démarre (branche `claude/ergonomie-gestion`).

## 07/11/2026 — Mission « Ergonomie de la gestion » : figeage et plan proposé (phases 1 à 4)
- Audit des écrans de gestion sur émulateur avec le menu modèle (captures `audit_front/ergonomie/avant/`) : pas de repère du moment du tournoi, Préparation en une page d'une dizaine d'écrans, liste de 27 produits répétée sans regroupement, courses sans rayons, icônes fausses, classeur Excel sans mise en forme.
- Maquette de 7 écrans (https://claude.ai/artifact/Nq98zwiUFctzRs43fcaa4S) et classeur prototype rempli avec le menu modèle (`audit_front/ergonomie/classeur_propose.xlsx`).
- Décisions 61 à 67 validées par Kinder : tableau de bord en trois temps, familles et rayons en listes fixes, cases cochées partagées, classeur mis en forme, icônes corrigées ; caisse, bilan et calculs inchangés.
- Critère de fin écrit et validé par Kinder ; plan E1 à E9 et préalables validés par Kinder (PLAN_STOCK_COURSES.md, section 14), avec le prompt de lancement de la session mère.

## 07/11/2026 — Mission « Préparer l'événement », P11 : clôture (version 1.2.0)
- Parcours automatique du critère de fin sur émulateur : créer, télécharger le modèle, le remplir, l'importer, retrouver le stock de départ, prévision d'après l'an passé, corriger un chiffre, lancer les courses, ouvrir, vendre, clôturer, exporter le même classeur.
- Version 1.2.0 (build 3). Texte de vérification pour une autre IA dans PLAN_STOCK_COURSES.md.
- **Résumé de la mission** : un événement naît « En préparation » (P1) avec son stock de départ (P2), ses personnes et sa durée (P3) et une prévision à sources — menu, événement passé, classeur Excel, correction à la main (P4) ; un classeur Excel se télécharge (P5), s'importe dans la Préparation (P6) et pour créer un menu (P7), et l'événement s'exporte en classeur complet (P8) ; le classeur de l'an passé est prêt à importer (P9) ; les apports nommés des bénévoles sont notés au stock, au bilan et à l'export (P10). Règles Firestore : `previsions`, `references`, `apports` et l'état « en préparation », déployées. Dépendances ajoutées : `excel` 4.0.6 et `file_picker` 11.0.3.
- Tests : 380 de logique et d'écrans, 234 de règles, parcours Android de la mission réussis. Vérification par une autre IA le 07/11/2026 : tous les critères réussis, aucun défaut.

## 07/11/2026 — Mission « Préparer l'événement », P10 : apports nommés
- Caisse, écran Stock : « Ajouter un apport » (nom, nombre de parts) sur les produits « part » ou apportés : le stock monte du même nombre et l'apport est noté avec le prénom et le gymnase. Nom vide ou parts hors 1 à 1000 refusés.
- Bilan : rubrique « Apports » (« Quiche, 8 parts, Léa, Gymnase A »), limitée aux gymnases visibles et à la vue ; export : même rubrique dans la feuille Bilan.
- Règles d'accès : collection `apports` (création par un membre à caisse ouverte, avec la hausse de stock correspondante ; lecture par la gestion). Déployées le 07/11/2026.
- Tests : 380 de logique et d'écrans, 234 de règles, parcours Android.

## 07/11/2026 — Mission « Préparer l'événement », P9 : import de l'an passé
- Classeur `recette/historique-tournoi-an-passe.xlsx` produit d'après les quantités estimées du fichier d'organisation de l'an passé (relevé de ce qui est repris ou non dans PLAN_STOCK_COURSES.md). Il reste hors dépôt.
- Test Android : import sans erreur, consommations égales au calcul à la main (113 personnes, 2 jours). Aucun changement de règles ni de dépendance.

## 07/11/2026 — Mission « Préparer l'événement », P8 : export complet du tournoi
- Bilan : « Exporter (Excel) » remplace « Exporter (CSV) » (supprimé). Le classeur contient les cinq feuilles : Menu, Stock de départ, Historique (personnes, jours, quantités vendues non annulées par gymnase et produit), Courses (achats de la série validée, total de série, cumul des séries précédentes, lignes libres) et Bilan (les rubriques de l'ancien CSV). Réimporté dans la Préparation d'un autre événement, son Historique donne la même consommation que la source « événement passé ».
- Aucun changement de règles ni de dépendance. Tests : 375 de logique et d'écrans, 6 parcours Android.

## 07/11/2026 — Mission « Préparer l'événement », P7 : importer un menu
- Écran Menus : « Importer un menu depuis Excel » : lit la feuille Menu d'un classeur, affiche un résumé avant écriture (produits à créer, lignes invalides ou en double listées et ignorées), demande le nom, puis crée un NOUVEAU menu (types, prix, recettes, ratios, consommations). Fichier illisible ou sans produit lisible : message clair, rien de créé.
- Écran de résumé partagé avec l'import de la Préparation. Aucun changement de règles ni de dépendance.
- Tests : 366 de logique et d'écrans, parcours Android (menu importé → événement créé sans erreur).

## 07/11/2026 — Mission « Préparer l'événement », P6 : importer dans la Préparation
- « Importer un classeur » : choix du fichier, résumé avant toute écriture (stocks appliqués, références créées, lignes ignorées avec leur raison), puis « Appliquer ». Le stock de départ du fichier s'applique (événement en préparation seulement) ; chaque événement de la feuille Historique devient une référence « nom (Excel) », réutilisable dans les sources de la prévision (étape 3). Fichier illisible ou d'un autre format : message clair, rien n'est écrit. Aucune vente créée.
- Règles d'accès : collection `references` de l'association (gestion), effacée avec l'association. Déployées le 07/11/2026.
- Dépendance ajoutée (accord de Kinder) : `file_picker` 11.0.3, version exacte.
- Tests : 352 de logique et d'écrans, 230 de règles, parcours Android.

## 07/11/2026 — Mission « Préparer l'événement », P5 : télécharger le modèle Excel
- Préparation : carte « Classeur Excel » avec « Télécharger le modèle Excel » : un `.xlsx` à quatre feuilles (Menu, Stock de départ, Historique, Courses), chacune avec une ligne d'aide et ses en-têtes. Menu et Stock de départ contiennent déjà les produits et gymnases de l'événement ; le fichier part par la feuille de partage d'Android.
- Dépendance ajoutée (accord de Kinder) : `excel` 4.0.6, version exacte. Aucun changement de règles.
- Tests : 310 de logique et d'écrans, parcours Android (le fichier relu redonne exactement les données).

## 07/11/2026 — Mission « Préparer l'événement », P4 : prévision à sources
- Préparation, étape 3 : tableau produit / consommation par personne et par jour / source. Par défaut le chiffre du menu ; « D'après un événement passé » calcule ventes non annulées ÷ personnes ÷ jours (événements passés sans personnes réglées non proposés) ; chaque chiffre reste modifiable (« Modifié à la main »), le menu ne change jamais. Courses calcule avec ces chiffres.
- Règles d'accès : sous-collection `previsions` (gestion qui lance les courses) ; effacée avec l'association. Déployées sur le vrai projet le 07/11/2026.
- Tests : 293 de logique et d'écrans, 215 de règles, 7 parcours Android.

## 07/11/2026 — Mission « Préparer l'événement », P3 : personnes et durée
- Préparation, étape 2 : durée de l'événement (0,5 à 30 jours) et personnes attendues par gymnase (0 à 1000), réglées par le responsable ou un gestionnaire rattaché à tous les gymnases ; lecture seule pour les autres et pour un événement clôturé.
- Courses ne règle plus les personnes : elle les affiche (« réglé dans la Préparation ») et renvoie vers la Préparation. Son choix de durée devient local : « Tout l'événement » (par défaut), demi-journée, jour complet, plus ; il ne change plus la durée de l'événement.
- Aucun changement de règles d'accès. Tests : 269 de logique et d'écrans, 6 parcours Android.

## 06/11/2026 — Mission « Préparer l'événement », P2 : onglet Préparation et stock de départ
- Bouton « Préparation » dans l'événement (gestion seulement) : étape 1, quantité de départ de chaque produit fini, gymnase par gymnase (un gestionnaire ne voit que les siens). Même chiffre que dans « Gymnases et stocks ». Les restes repris de l'événement précédent sont pré-remplis, marqués « repris de l'événement précédent » et corrigeables. Une fois l'événement ouvert, le stock de départ se lit seulement.
- Règles d'accès : champ `repris` accepté sur le stock. Déployées le 06/11/2026.
- Tests : 261 de logique et d'écrans, 204 de règles, 4 parcours Android.

## 06/11/2026 — Mission « Préparer l'événement », P1 : état « En préparation » (branche `claude/preparation-evenement`)
- Un événement naît « En préparation » : seule la gestion le voit, aucune caisse ne s'y ouvre. « Ouvrir l'événement » (responsable ou gestionnaire rattaché à tous les gymnases) le passe « En cours ». Les événements créés avant restent « En cours ».
- Règles d'accès : la gestion peut régler un événement en préparation comme un événement en cours ; caisses, ventes, clôture et lecture des bénévoles restent réservées à « En cours ». Déployées sur le vrai projet le 06/11/2026 (accord de Kinder pour la mission). Tant que l'APK 1.2.0 n'est pas installé, l'ancienne application ne peut plus créer d'événement.
- Tests : 252 de logique et d'écrans, 197 de règles, parcours Android `evenements_test` et `restes_test`.

## 06/11/2026 — Mission « Préparer l'événement » : plan prêt (phase 4)
- Décision 60 : état « En préparation » (invisible aux bénévoles, aucune caisse, « Ouvrir l'événement »).
- Plan P1 à P11, critères de chaque étape, format du classeur Excel et trois préalables validés par Kinder (PLAN_STOCK_COURSES.md, section 13), avec le prompt de lancement de la session mère.
- Démarrage du chantier après le test de Kinder sur téléphone des missions en attente.

## 06/11/2026 — Mission « Préparer l'événement » : figeage (phase 3)
- Décisions 53 à 59 validées par Kinder : onglet Préparation (stock de départ, prévision, courses), stock de départ des produits finis par gymnase, personnes et durée réglées dans la Préparation, prévision à trois sources (menu, événement passé, Excel), modèle Excel à quatre feuilles qui remplace l'export CSV, import de l'Excel de l'an passé, apports nommés des bénévoles.
- Dépendances accordées : lecture et écriture d'un fichier Excel, choix d'un fichier sur le téléphone.
- Critère de fin de mission écrit et validé par Kinder (bloc de statut de PROJET_CONTEXTE.md).
- Retours du 01/11/2026 (R1 à R5) : R1 déjà fait, R2 à R5 repris par ces décisions.

## 05/11/2026 — Consolidation, temps 2 : vérification par une autre IA
- « Plan initial (étapes 1 à 14) » : « En attente de ma capture » → « En implémentation », renvoyée au temps 3. Non vérifiable : aucun critère de fin écrit ; RECETTE.md suppose une vraie connexion Google, deux téléphones et la vraie base.
- « Stock et courses » (section 11) et « C1 + B1 à B5 » (section 12) : réussies (copie locale de Firebase, émulateur ; 247 + 186 + 27 tests réussis). Restent le test et la validation de Kinder.
- Fiche d'état remise à jour le 06/11/2026 : B1, B2 et B5 « Close », B6 « vérification faite, en attente du test de Kinder », C1 « fusionnée dans `main` » (branche citée supprimée depuis).

## 30/10/2026 — Mission C1 : courses en plusieurs séries et partage de la liste (branche `claude/c1-courses-partielles`)
- Après une validation, « Nouvelle série de courses » ouvre une liste vide pour les achats suivants. Chaque validation ajoute au stock et au coût une seule fois ; un bandeau rappelle les séries déjà validées, le coût cumulé et ce que le stock a déjà reçu. Le bilan compte le coût de toutes les séries, même quand la suivante se prépare.
- Bouton « Partager la liste » : la liste « À acheter » et les lignes libres, en texte, par la feuille de partage d'Android.
- Règles d'accès : cumul (`cumulSeries`, `cumulCout`, `cumulAjouts`) borné et immuable en préparation ; seule une liste validée repart, vide, avec le cumul exact. Déployées sur le vrai projet le 30/10/2026 (accord de Kinder).
- Tests : 247 de logique et d'écrans, 186 de règles, `courses_test` Android (2 parcours). Série complète des parcours non relancée.
- Étape B6 : texte de vérification pour une autre IA rédigé (section 12 de `PLAN_STOCK_COURSES.md`) ; la vérification reste à faire.

## 29/10/2026 — Vérification indépendante du chantier « Stock et courses »
- Une IA qui n'a pas écrit le code a refait toutes les suites et vérifié les 11 critères : tous réussis, aucun défaut bloquant. Rapport et captures dans `audit_front/captures_stock_courses/verif_ia/`.
- Règles d'accès : le compteur de gymnases d'un événement ne monte plus qu'avec la naissance du gymnase (nouveau champ `dernierGymnase` posé dans le même lot) ; avant, un gestionnaire pouvait le monter seul et retirer à tous les gestionnaires l'accès aux courses et à la clôture. Déployées sur le vrai projet le 29/10/2026 (accord de Kinder).
- Décision 44 : limite acceptée par Kinder sur le stock (un bénévole peut techniquement, en contournant l'application, corriger la quantité d'un produit de son gymnase).
- Projection des lectures corrigée à la hausse (section 10 du plan) : 3 gymnases ≈ 53 % du quota ; 8 gymnases ≈ 81 % avec un seul appareil de gestion, dépassement avec deux. À confirmer dans la console Firebase après un vrai événement.

## 28/10/2026 (nuit, fin) — Chantier « Stock et courses », étape 8 : recette
- Parcours automatique complet de bout en bout (menu du modèle, 2 gymnases, courses pré-remplies et validées, ventes, stock bas puis rupture, « vide », bilan avec coût et résultat, CSV relu), chiffres calculés à la main.
- Lectures Firestore mesurées (compteur `lib/mesure.dart`, inactif en production) et réduites : les stocks sont écoutés une seule fois par événement au lieu de 2 à 3. Par vente en direct : gestion 7,12 → 2,93 lectures, caisse 6,50 → 3,50. Projection : 3 gymnases ≈ 39 % du quota de 50 000 par jour ; 8 gymnases ≈ 79 % avec deux appareils de gestion (avant : 137 %). Détail en section 10 de `PLAN_STOCK_COURSES.md`.
- Version 1.1.0 (numéro 2) ; APK de recette reconstruit dans `recette/` (70 Mo). Il est maintenant signé avec la clé de publication du projet (plus la clé d'essai) : l'ancienne version doit être désinstallée avant l'installation.
- Texte de vérification pour une autre IA (section 11 de `PLAN_STOCK_COURSES.md`) ; `RECETTE.md` remis en ordre.
- Tests : 210 de logique et d'écrans, 166 de règles, 26 parcours Android (nouveaux : `chantier_complet_test`, `lectures_test`).

## 28/10/2026 (nuit, suite) — Chantier « Stock et courses », étape 7 : bilan et export CSV
- Bilan, vue commune : « Coût des courses » et « Résultat » (ventes moins coût) quand les courses sont validées ; « Courses non validées » sinon. Vue d'un gymnase : la mention que le coût concerne tout l'événement. Le coût n'apparaît que pour le responsable et le gestionnaire de tous les gymnases.
- Bouton « Exporter (CSV) » : un fichier `bilan-<événement>-<date>.csv` pour la vue affichée (totaux, modes, produits et stock restant, caisses, jours, heures, ventes annulées), prêt pour Excel (« ; », virgule décimale, accents lisibles), remis à la feuille de partage d'Android.
- Montants négatifs bien affichés (« -390,50 € »).
- Dépendance ajoutée avec l'accord de Kinder : `share_plus` 10.1.4 (partage du fichier).
- Règles d'accès : aucune modification (rien à déployer).
- Tests : 210 de logique et d'écrans (nouveau : `export_bilan_test`, CSV comparé ligne à ligne à des chiffres calculés à la main), 166 de règles, 24 parcours Android (le bilan avec coût s'ajoute à `courses_test`).

## 28/10/2026 (nuit, suite) — Chantier « Stock et courses », étape 6 : courses, validation
- Bouton « Valider les courses » : écran des quantités réellement achetées (pré-remplies, en kg ou L quand c'est lisible), de ce que cela ajoute au stock de chaque gymnase (« limité par … » quand un ingrédient manque) et du coût total (obligatoire, 0 si inconnu).
- « Confirmer » ajoute tout au stock, démarre le suivi des produits qui n'en avaient pas, fait monter le total de référence, enregistre achats, rendements et coût, et fige la liste (bandeau « Courses validées le … »). Tout dans un seul lot : tout est ajouté ou rien. Une liste validée ne se rejoue pas. La validation demande le réseau.
- Calcul inverse en logique pure (décision 38) : ingrédient limitant, ingrédients partagés répartis proportionnellement, litres vers verres, arrondi vers le bas avec répartition au plus grand reste entre gymnases.
- Règles d'accès : la liste passe de « preparation » à « validee » (achats, rendements, coût, date), puis ne bouge plus. Déployées sur le vrai projet le 28/10/2026 (accord de Kinder).
- Tests : 195 de logique et d'écrans (calculs refaits à la main), 166 de règles, 24 parcours Android (validation dans `courses_test`).
- Aucune dépendance ajoutée.

## 28/10/2026 (nuit, suite) — Chantier « Stock et courses », étape 5 : courses, préparation
- Nouveau bouton « Courses » sur l'événement (responsable, ou gestionnaire rattaché à tous les gymnases). Réglages : nombre de jours (2 par défaut) et personnes attendues par gymnase.
- Quantités de produits finaux pré-remplies par gymnase (personnes × jours × consommation), modifiables, produits cochables ; « Suggéré : stock bas » pour les produits à réapprovisionner.
- Liste « À acheter » calculée : ingrédients additionnés d'une recette à l'autre (g/kg et cl/L convertis, arrondi à l'unité supérieure), litres pour les produits au litre, produits à la part ou à l'unité tels quels ; champ « Il reste » par achat ; lignes libres (matériel d'organisation) qui n'entrent pas dans le stock.
- Tout s'enregistre automatiquement (document `courses/liste`) et se retrouve en rouvrant l'écran.
- Règles d'accès : `nbJours` (1 à 30) sur l'événement, `personnes` (0 à 1000) sur le gymnase, document `courses/liste` borné, tout réservé au responsable et au gestionnaire de tous les gymnases. Déployées sur le vrai projet le 28/10/2026 (accord de Kinder).
- Tests : 187 de logique et d'écrans (nouveau : `courses_test`, calculs faits à la main), 162 de règles (nouveau : `courses.test.mjs`), 23 parcours Android (nouveau : `courses_test`).
- Aucune dépendance ajoutée.

## 28/10/2026 (nuit, suite) — Chantier « Stock et courses », étape 4 : rupture et stock bas en caisse
- Caisse : un produit épuisé passe en rouge clair (« Épuisé »), un produit à 10 % ou moins du dernier total de stock en orange clair (« Stock bas : n »), un produit sans quantité signalé « vide » en rouge clair (« Vide »). La vente n'est jamais bloquée. Visible par la gestion et par le bénévole.
- Suivi en direct de la gestion : signal sous le produit ; en vue commune, les gymnases concernés ; en vue d'un gymnase, le signal seul.
- La vente et les baisses de stock sont écrites dans un seul lot, ainsi que l'annulation et le retour au stock : une vente n'arrive plus sans sa baisse de stock, même après une coupure du réseau.
- Règles d'accès : aucune modification (rien à déployer). Un test vérifie qu'un lot de 13 produits est accepté et qu'une baisse refusée annule aussi la vente.
- Tests : 175 de logique et d'écrans (nouveau : `rupture_stock_test`), 157 de règles, 22 parcours Android (nouveau : `rupture_test`).
- Aucune dépendance ajoutée.

## 28/10/2026 (nuit) — Chantier « Stock et courses », étape 3 : stock par rôle
- Un bénévole dont la caisse est ouverte ajoute des parts (de 1 à 1000, produits de type « part » seulement) depuis le bouton « Parts et produits vides » de sa caisse. Il ne peut rien régler d'autre.
- Le stock porte maintenant un **total de référence** (`reference`) : posé à la création du stock, remis à la quantité par un réglage de la gestion, augmenté par un réapprovisionnement ou un ajout de parts. Les stocks plus anciens, sans référence, la prennent d'après leur quantité au premier ajout. Il servira au « stock bas » (étape 4).
- Un produit sans quantité suivie peut être signalé « vide » (gestion ou bénévole à sa caisse) et retiré : interrupteur « Vide » dans « Gymnases et stocks » et dans l'écran du bénévole. Stocké dans `gymnases/{g}/vides/{produit}`, effacé avec l'association. L'affichage en caisse et en suivi viendra à l'étape 4.
- Règles d'accès : trois écritures distinctes sur un stock (réglage de la gestion, vente ou annulation, ajout de parts) ; sous-collection `vides`. Déployées sur le vrai projet le 28/10/2026 (accord de Kinder).
- Tests : 166 de logique et d'écrans, 155 de règles (nouveau fichier `stock_role.test.mjs`, 8 tests), 21 parcours Android (nouveau : `stock_role_test`).
- Aucune dépendance ajoutée.

## 28/10/2026 (soir) — Chantier « Stock et courses », étape 2 : modèle générique et logos
- Création d'un menu : « Partir du modèle », « Copier un menu existant » ou menu vide. « Partir du menu type » devient « Partir du modèle » ; nouvelle action de copie (types, recettes, images et stocks repris).
- Modèle (`assets/menu_type.json`) : 13 produits (croque-monsieur et croque chèvre composés, tartiflette, café et soda au litre, thé, tarte, flan, barre, fruit, salade, crêpe, bonbons offerts) avec types, recettes, ratios et consommations de départ (estimations tirées de la liste de courses de l'an dernier, décision 43). Prix = valeurs de départ. Le gâteau salé est retiré.
- 10 logos de Kinder dans `assets/logos/` (1,9 Mo), affichés à la place des icônes du système : photo, puis logo, puis icône. Nouvelle clé d'icône `tarte` (flan = `gateau_sucre`).
- Règles d'accès : clé `tarte` ajoutée à la liste des icônes ; déployées sur le vrai projet le 28/10/2026 (accord de Kinder).
- Tests : 166 de logique et d'écrans, 147 de règles (dont le modèle de 13 produits et un événement à 3 gymnases en un lot), 19 parcours Android (nouveau : `copie_menu_test`). Le parcours « recette » utilise désormais un menu de test figé (l'ancien menu type) pour que ses chiffres ne dépendent pas du modèle.
- Aucune dépendance ajoutée.

## 28/10/2026 — Chantier « Stock et courses », étape 1 : types de produit et recettes
- Formulaire « Produit » d'un menu : type (composé, à l'unité, à la part, au litre), recette pour UN produit (jusqu'à 20 ingrédients, quantité fractionnaire, unité parmi unité, tranche, g, kg, cl, L), nombre de verres par litre, consommation par personne et par jour. Champs affichés selon le type ; un produit sans type reste « unité » (prix, stock et image intacts).
- L'événement copie type, recette, ratio et consommation avec le produit (figés comme le prix) ; le détail de l'événement les affiche.
- Messages clairs : composé sans ingrédient, quantité à zéro ou négative, ratio à zéro, plus de 20 ingrédients.
- Règles d'accès : champs `type`, `conso`, `ingredients`, `verresParLitre` contrôlés (menu et copie d'événement) ; la recette est vérifiée position par position, de façon compacte, à cause de la limite de 1000 expressions par requête. Déployées sur le vrai projet Firebase le 28/10/2026, sur accord de Kinder.
- Vérifié : analyse sans erreur, 162 tests de logique et d'écrans, 146 tests de règles (14 nouveaux), 18 parcours Android verts. Captures : `audit_front/captures_stock_courses/` (rendu de test : les libellés de boutons y apparaissent en blocs, limite de la police de test).
- Aucune dépendance ajoutée. Reste : vérification par une autre IA, puis capture de Kinder (ferme la mission).

## 27/10/2026 (fin) — Cadrage de l'étape 1 clos
- Critère de validation de l'étape 1 écrit (délégué par Kinder) dans `PLAN_STOCK_COURSES.md`. Étape 1 prête à implémenter.
- Tranché par Kinder : une liste de courses pour tout l'événement (quantités par gymnase) ; le bénévole ajoute seulement des
  parts ; le flan est le gâteau sucré. Reste à confirmer à l'étape 2 : la tarte confiture et le logo du gâteau salé.
- Aucun code modifié, aucune dépendance ajoutée.

## 27/10/2026 (suite) — Plan détaillé du chantier « Stock et courses »
- Nouveau `PLAN_STOCK_COURSES.md` (5e et dernier fichier de documentation autorisé) : modèle de données cible, les 8 étapes
  (ce que Kinder voit, stratégie, fichiers, ce qu'on ne fait pas, points à trancher au cadrage), registre du cahier des
  charges (retenu / écarté / reporté), risques, suivi.
- Les 10 logos fournis par Kinder sont conservés, réduits à 512 px, dans `audit_front/logos_menu_modele/` (intégration à l'étape 2).
- Aucun code modifié, aucune dépendance ajoutée.

## 27/10/2026 — Figeage du chantier « Stock et courses »
- Cahier des charges d'une IA de l'association comparé à l'application : l'existant couvre la caisse, le stock par gymnase,
  le bilan et le fonctionnement hors réseau ; manquent états du stock, entrées, courses, recettes, export.
- Décisions 33 à 41 figées dans PROJET_CONTEXTE.md : droits sur le stock par rôle, produit coloré en rupture (sans blocage),
  quatre types de produit, modèle générique modifiable, module Courses avec calcul inverse, stock bas à 10 % du dernier total,
  éléments écartés, export CSV, plafond de modules supprimé.
- Revue d'équipe Hermès (Chef, Technique, Recherche) menée par Kinder sur Telegram : quotas d'écritures Spark tenables ;
  vente et stock à écrire dans un même lot ; lectures du suivi en direct à mesurer. Technique n'a pas pu lire le projet
  (la fiche du parc ne couvre pas le-comptoir-60ba8) : mise à jour de la fiche à faire sur le serveur.
- Ajout (même jour) : décision 42, pré-remplissage modifiable des quantités de courses à partir des réglages de l'événement
  (personnes par gymnase, jours) et d'une consommation par personne et par jour portée par chaque produit ; plan validé en 8 étapes.
- Aucun code modifié, aucune dépendance ajoutée.

## 18/10/2026 — Exploration : paiement carte avec Monetico
- Cadrage en phase 2 du besoin du club : éviter la double saisie entre Le Comptoir et Monetico Tap to Pay.
  Recherches et orientations consignées dans PROJET_CONTEXTE.md section 7 (aucune décision figée).
- Projet remis en place sur un second poste (clone, dépendances) ; outillage Android et fichiers Firebase
  hors git encore à installer sur ce poste.
- Aucun code modifié, aucune dépendance ajoutée.

## 06/10/2026 — Préparation de la publication Play Store
- Clé de signature de publication dédiée ; `build.gradle.kts` la lit dans `android/key.properties` (absent = clé de débogage).
  Version 1.0.0+1 construite en bundle (`flutter build appbundle --release`) et envoyée en test interne.
- Politique de confidentialité publique (`docs/confidentialite.html`, GitHub Pages depuis `main` /docs).
- Fiche : image de présentation 1024x500 (`fabriquer_presentation.py`), textes (`play_store/textes_fiche.txt`),
  6 captures 1080x2160 fabriquées sur l'émulateur (`integration_test/captures.dart`, `play_store/captures/lancer_captures.ps1`).
- Aucune dépendance ajoutée, aucun écran modifié.

## 05/10/2026 (soir) — Logo, icône et écran de démarrage ; vérification complète
- Logo : piste A « auvent et tasse » retenue par Kinder (décision 32). Icône Android adaptative (fond anthracite
  + symbole vectoriel dans la zone de sécurité), icônes des anciens Android, écran de démarrage anthracite avec le
  symbole (`launch_background.xml`), `play_store/icone_512.png`. Script `audit_front/proposition/logo/fabriquer_icones.py`.
  Aucun code Dart modifié, aucune dépendance ajoutée.
- Vérification complète faite ce jour sur le dernier code (images modifiables + bilan) : analyse sans erreur, 141 tests
  de logique et d'écrans, 132 tests de règles, 19 parcours Android verts ; règles d'accès déployées sur le vrai projet.
  (`ecran_caisse_test` passe : le défaut noté plus bas venait d'un poste sans `firebase_options.dart`.)
- APK de recette reconstruit (icône et écran de démarrage vérifiés sur l'émulateur). Prochaine étape : recette de Kinder.

## 05/10/2026 — Images des produits d'un événement, et bilan lisible
- Constat : une image changée dans un menu n'apparaissait ni en caisse ni dans l'événement. C'est la
  décision 13 (l'événement copie le produit à sa création) : un événement créé avant le changement garde
  l'ancienne image. Ce n'est pas un bogue de copie ; il manquait un moyen de corriger l'image après coup.
- Nouveau : dans le détail d'un événement EN COURS, la gestion touche un produit pour changer son image
  (icône modèle, photo, ou rien). Nom, prix et stock restent figés. La caisse et le bilan reprennent
  l'image aussitôt (flux en direct). Règles d'accès : mise à jour d'un produit d'événement autorisée à la
  gestion, uniquement pour `icone` / `photo`, événement en cours, mêmes limites que pour un menu.
- Code : le choix d'image du formulaire produit devient `SelecteurImage` (ecran_menu.dart), réutilisé par
  `demanderImageProduit` ; `DepotEvenements.modifierImageProduit`. Aucun module ni dépendance ajouté.
- Bilan : mise en page refaite (même contenu, mêmes chiffres, mêmes clés). Total en bandeau sombre ;
  cartes par section avec barres de proportion (modes de paiement, produits, heures de pointe) ;
  produits avec leur image, quantité, stock et montant alignés ; classements numérotés ; caisses avec
  pastille Clôturée / Ouverte ; ventes annulées barrées avec leur trace ; messages d'état (provisoire,
  définitif, clôture forcée, caisses ouvertes) dans des bandeaux de la couleur de leur sens.
- Tests : les lignes du bilan sont maintenant plusieurs textes ; les tests lisent le contenu d'un bloc
  (textes joints par « | »). Tests de logique/écrans : tous verts SAUF ecran_caisse_test.dart, qui
  ne se charge pas sur ce poste car `lib/firebase_options.dart` (ignoré par git) y manque.
  Tests de règles (images.test.mjs, 2 nouveaux) et parcours Android : mis à jour mais NON lancés
  (pas d'outil Firebase ni d'émulateur sur ce poste).

## 04/10/2026 — Front, mission a1 (thème et composants)
- Nouveau module `lib/theme.dart` (23 modules sur 24) : palette de la charte (décision 31), thème de toute
  l'application (anthracite, fond de lin, barres de titre, boutons arrondis à 14, cartes à 16, champs à
  contour, boîtes de dialogue, sélecteur de vue, messages), et `TypeAction` : une couleur par sens
  (gérer = prune, analyser = framboise, réussir = sauge, attention = ocre, danger = brique en contour).
- Appliqué aux écrans existants SANS changer leur disposition : « Menus », « Changer le code »,
  « Gymnases et stocks », « Nouveau menu » / « Produit » en prune ; « Voir le bilan » et le sélecteur
  Commun / Gymnase en framboise ; « Clôturer ma caisse » et l'état « En cours » en sauge ; « Corriger » en
  ocre ; « Annuler », « Retirer », « Supprimer », « Forcer la clôture » en brique (contour, sauf dans les
  boîtes de confirmation). « Clôturer l'événement » (toutes caisses clôturées) en sauge.
- Petits ajustements de mise en page pour que les champs à contour ne se touchent pas (accueil, gymnases du
  formulaire d'événement, produit) et sous-titre de la caisse lisible dans la barre sombre.
- Aucun fonctionnement, donnée ou règle modifié ; aucune dépendance ajoutée ; Key conservées.
- Tests : analyse sans erreur, 137 tests de logique et d'écrans, 130 tests de règles, 19 parcours Android
  verts. Test d'événements : l'aide de parcours attend maintenant que le formulaire se mette en page
  (le bouton « Créer l'événement » descend un peu plus bas), sans affaiblir de vérification.
- Captures : audit_front/a1 (61 écrans) ; planche avant / après : audit_front/proposition/a1_avant_apres.html.
- Reste de l'étape (a2) : icône et écran de démarrage, après réception du logo.


## 04/10/2026 — Front : identité visuelle figée (palette)
- Audit et mission de cohérence faits (voir plus bas). Palette « Anthracite & pigments » validée par
  Kinder après six directions écartées (braise, lagon, marine et jaune, sapin et parquet, denim) et un
  comparatif de six dominantes (choix : anthracite). Décision 31 de PROJET_CONTEXTE.md.
- Livrables de la proposition (hors application) : audit_front/proposition/ (page de maquettes
  avant/après, comparatif des six dominantes, brouillon de logo, brief pour une autre IA).
- Couleur « analyser » : le pétrole (bleu-vert) est remplacé par la framboise cassée #A04467 (choix de Kinder après comparaison avec cacao et taupe).
- Aucun code de l'application modifié par cette étape. Prochaine : mission « fondation » (thème et
  composants) après accord de Kinder ; icône et démarrage après réception du logo.


## 04/10/2026 — Front, mission 0 (cohérence avant l'identité visuelle)
- Audit visuel fait (61 captures « avant » : audit_front/avant) ; cette mission corrige les incohérences
  d'USAGE, sans toucher au fonctionnement, aux données ni aux règles d'accès. Couleurs, typographie,
  icônes et logo restent pour la proposition d'identité visuelle.
- Pluriels corrects partout : « 1 vente », « 4 ventes », « 1 vendu », « 2 caisses non clôturées »
  (fini les « vente(s) »). Aide `pluriel` / `accord` dans ticket.dart. Les textes qui changent :
  bilan, suivi en direct, statut des caisses, clôture de caisse, messages de clôture forcée.
- Caisse : les boutons d'encaissement (Espèces, Carte, Chèque) deviennent l'action principale (pleins,
  plus hauts, texte plus gros) ; « Remise à zéro » devient un bouton secondaire (contour) ; la bande
  « Mes ventes » prend toute la largeur ; « Annuler » / « Corriger » ont une zone d'appui de 48 px.
- Événement : « Gymnases et stocks » et « Voir le bilan » passent AVANT le suivi en direct (long) ;
  « Forcer la clôture » est en rouge (danger) ; « Clôturer l'événement » (toutes caisses clôturées)
  reste normal.
- Accueil : le message d'erreur s'affiche en haut de l'écran (celui du bas passait inaperçu).
- Paramètres : « Retirer de l'association » en rouge, zone d'appui de 48 px.
- Tests : textes adaptés dans 10 fichiers de test (pluriels), une expression du parcours de recette,
  et deux aides de parcours Android (recette, vues) qui attendent maintenant que l'écran se stabilise
  avant d'appuyer (le bouton « Voir le bilan » est plus haut : le contenu au-dessus bougeait pendant
  le chargement). Aucun test affaibli.
- Résultats : analyse sans erreur, 137 tests de logique et d'écrans, 130 tests de règles, 19 parcours
  Android verts. Captures « après » : audit_front/apres (hors réseau et gymnase unique ajoutés).
- Outils d'audit conservés : audit_front/ (parcours de capture, pilote, scripts). Défaut de MES données
  de démonstration, pas de l'application : accent de « Zoé » abîmé dans les ventes envoyées par HTTP.


## 04/10/2026 — Gymnases, mission M6 (recette multi-gymnases et finitions) — CHANTIER TERMINÉ
- Le parcours de recette automatique passe à deux gymnases : événement créé avec « Gymnase A » et
  « Gymnase B » par le formulaire ; Gus gestionnaire de A, Zed gestionnaire de B (nommé et activé
  avec Google) ; Léa vend dans A ; Zoé arrive par le QR code du gymnase B (faux lecteur), ouvre PAR
  ERREUR une caisse dans A, la clôture sans vente, puis ouvre dans B (changement de gymnase) ; Gus
  ne voit que A, Zed que B et annule la vente de Zoé sous son nom ; le responsable force la
  clôture. Bilans écrits à la main : COMMUN 23,50 € en 7 ventes (24 chiffres inchangés), A 16,00 € en
  4 ventes, B 7,50 € en 3 ventes ; A + B = commun vérifié (ventes, modes, produits, jours) ; les
  trois vues passent sur l'écran.
- Fiche de test unique (RECETTE.md) mise à jour : avant de commencer (supprimer les associations
  d'essai de l'ancien format), gymnases, gestionnaires rattachés, vues commune/distincte, QR code et
  vrai scan à la caméra, contrôles sur le vrai serveur (événement à nombreux gymnases et produits en
  un lot, ouverture de caisse sans réseau puis ventes).
- Revue des limites : 22 modules sur 24, 4 fichiers de documentation sur 5, uniquement les
  dépendances accordées (qr_flutter et mobile_scanner en plus), aucune structure vide, aucun
  « à faire plus tard ».
- Tests finaux : analyse sans erreur, 137 tests de logique et d'écrans, 130 tests de règles,
  19 parcours Android (batterie complète verte), règles déployées (dernière mise en ligne en M3,
  inchangées depuis), application de recette refaite (66,5 Mo, signature = celle enregistrée pour
  Google, lancée sur émulateur).
- Reste pour Kinder (jamais testé ici) : vrai scan à la caméra, vraie connexion Google, vrai
  choix de photo, vraie coupure de réseau, installation sur un vrai téléphone, contrôles de la
  section 13 de RECETTE.md sur le vrai serveur. Supprimer d'abord les associations d'essai de
  l'ancien format.

## 04/10/2026 — Gymnases, mission M5 (QR code et partage)
- Chaque gymnase a un QR code (responsable et gestionnaires rattachés, depuis « Gymnases et
  stocks » > « Partager ») : il contient le code d'accès de l'association, l'événement et le
  gymnase (`lecomptoir://rejoindre?v=1&c=…&e=…&g=…`), avec le code en texte et « Copier le
  code ». Si le responsable change le code, l'écran se met à jour et les anciens QR cessent de
  fonctionner (avertissement affiché).
- Bouton « Scanner un QR code » sur l'écran d'accueil et sur l'écran de l'association. Non-membre :
  prénom demandé, il rejoint l'association, l'événement s'ouvre avec le gymnase proposé en premier
  (« QR code lu : … ») ; membre : direct. Messages clairs : QR illisible, code périmé, autre
  association, événement clôturé ou inexistant, gymnase inconnu ; caméra refusée ou absente.
  Une caisse déjà ouverte ailleurs bloque l'ouverture (message de M2).
- Dépendances ajoutées sur accord (M5) : qr_flutter (dessiner) et mobile_scanner (lire). Android :
  autorisation de la caméra ; version minimale d'Android 7 (API 24). L'application de recette passe
  de 50 Mo à 66 Mo. 22 modules sur 24 (ecran_qr.dart).
- Le lecteur de QR est injectable : tests Android avec un faux lecteur. NON TESTÉ ICI : le vrai scan
  à la caméra d'un téléphone (à la recette).
- Tests : analyse sans erreur, 137 tests de logique et d'écrans (dont QR : aller-retour, contenus
  invalides, caractères spéciaux, QR affiché = lien attendu, copie du code, suivi d'un changement de
  code), 130 tests de règles (inchangées), 19 parcours Android dont le nouveau.
- CAUSE TROUVÉE de l'échec intermittent du parcours des gestionnaires (observé en M3 et M4) : un
  défaut de MES TESTS. Ils ouvraient une caisse et enregistraient une vente aussitôt ; l'émulateur
  peut évaluer la vente avant la caisse et la refuser. Reproduit : 5 ventes perdues sur 25 sans
  attente, 0 sur 25 avec attente. 4 parcours corrigés (attente de l'envoi de la caisse). À vérifier
  à la recette sur le vrai serveur : ouvrir la caisse SANS réseau, vendre, remettre le réseau
  (les deux écritures partent ensemble) ; l'ordre y est normalement garanti.

## 04/10/2026 — Gymnases, mission M4 (vue distincte / vue commune)
- Un sélecteur « Commun | Gymnase A | Gymnase B… » dans le suivi en direct et dans le bilan
  (seulement s'il y a un choix à faire). Vue commune = tous les gymnases additionnés, avec le
  stock total et son détail par gymnase ; vue distincte = un seul gymnase (ventes, caisses,
  stock, produits, modes, jours, heures de pointe, annulations). Chaque caisse indique son
  gymnase. Un gestionnaire ne voit que ses gymnases ; « Commun » seulement s'il est rattaché à
  tous (sinon son premier gymnase par défaut). Un seul gymnase : rien ne change.
- Preuve par le calcul à la main : deux gymnases aux stocks différents, bilans A (10,50 €,
  2 ventes), B (11,50 €, 3 ventes) et commun (22,00 €, 5 ventes) écrits à la main ; A + B =
  commun vérifié ; mêmes chiffres dans le calcul, l'écran et sur Android avec de vraies ventes
  datées posées sur le serveur local.
- DÉFAUTS RÉELS TROUVÉS ET CORRIGÉS PAR LES TESTS : (1) le bilan réutilisait les flux du suivi,
  or un flux déjà ouvert n'envoie plus son état à un second écran : le bilan restait vide,
  il a maintenant ses propres flux ; (2) quand une caisse disparaissait d'une vue, les éléments
  voisins de la colonne se réabonnaient (flux relus pour rien) : les cartes de caisses forment
  désormais un seul élément.
- Aucune règle d'accès nouvelle. Tests : analyse sans erreur, 128 tests de logique et d'écrans,
  130 tests de règles, 18 parcours Android (batterie complète verte deux fois de suite).
  Constat honnête : le parcours des gestionnaires (M3) a échoué dans 3 batteries complètes sur 6
  (« 0 vente » affiché pendant 30 s), jamais seul ; non expliqué malgré un diagnostic, les deux
  dernières batteries sont vertes. À surveiller à la recette. Application de recette refaite
  (signature vérifiée). 21 modules sur 24.

## 03/10/2026 — Gymnases, mission M3 (gestionnaires rattachés)
- Le responsable rattache chaque gestionnaire actif à un ou plusieurs gymnases (cases à
  cocher dans « Gymnases et stocks »). Un gestionnaire ne voit, n'annule et ne règle que
  ses gymnases : suivi en direct et bilan limités (mention « Vue limitée à vos gymnases »),
  écran des gymnases réduit aux siens. Sans rattachement : aucune vente visible. Retrait du
  statut de gestionnaire : le rattachement ne donne plus aucun droit.
- Clôture de l'événement : réservée au responsable ou à un gestionnaire rattaché à TOUS les
  gymnases (précision de la confirmation 4 : sinon il clôturerait sans voir les autres caisses).
- Modèle : rattachement stocké par gestionnaire (`evenements/{e}/rattachements/{uid}`), pas dans
  une liste sur chaque gymnase (nécessaire pour vérifier « rattaché à tous » dans les règles) ;
  compteur `nbGymnases` sur l'événement (monte de 1 avec chaque gymnase ajouté, dans le même
  lot) ; 8 gymnases au maximum par événement.
- Tir d'essai validé : la requête « caisses du gymnase g » (where gymnaseId == g) est acceptée
  pour le gestionnaire de g et refusée pour un autre gymnase ou sans filtre. Un gestionnaire
  qui crée un événement à 3 gymnases et 10 produits en un seul lot passe (limite d'accès par
  lot respectée dans l'émulateur).
- La suppression de l'association efface aussi les rattachements.
- Tests : analyse sans erreur, 108 tests de logique et d'écrans, 130 tests de règles (matrice
  de droits complète), 17 parcours Android dont le nouveau (deux gestionnaires, un par
  gymnase, lectures hors périmètre refusées par le serveur, clôture réservée, retrait).
  Constat honnête : deux batteries complètes lancées pendant que la machine était lente ont
  fait échouer chacune un parcours (délai de 30 s dépassé, ventes pas encore arrivées) ; les
  mêmes parcours passent seuls et la batterie complète suivante est entièrement verte.
- Règles déployées, application de recette refaite. 21 modules sur 24.

## 03/10/2026 — Gymnases, mission M2 (gymnases d'un événement, choix à l'ouverture)
- Formulaire de création : liste de gymnases (au moins un, noms de 1 à 40 caractères,
  tous différents), chacun part du stock du menu. Nouvel écran « Gymnases et stocks »
  (gestion, événement en cours) : ajouter et renommer un gymnase (jamais supprimer),
  changer une quantité, réapprovisionner (+n), suivre ou ne plus suivre un produit dans un
  gymnase. Un gymnase ajouté plus tard suit les mêmes produits que les autres, à zéro.
- Ouverture de caisse : un bouton par gymnase (un seul s'il n'y a qu'un gymnase),
  « Ma caisse : A (ouverte) » ; si une caisse est ouverte ailleurs : « Clôturez d'abord votre
  caisse à A » avec raccourci vers la clôture ; retour dans un gymnase déjà utilisé :
  « Rouvrir ma caisse ». Le nom du gymnase s'affiche sous le titre de la caisse.
- Règle ajoutée : la gestion peut arrêter le suivi d'un produit dans un gymnase (suppression
  du stock) tant que l'événement est en cours (test de règles ajouté).
- Tests : analyse sans erreur, 103 tests de logique et d'écrans, 116 tests de règles,
  nouveau parcours Android (2 gymnases aux stocks différents, stock réglé/réapprovisionné,
  gymnase ajouté et renommé, changement de gymnase refusé puis accepté après clôture,
  retour dans le premier gymnase, second bénévole dans un autre gymnase en parallèle).
  Modules : 21 sur 24.

## 03/10/2026 — Gymnases, mission M1 (socle invisible)
- Nouveau modèle de données, sans changement visible : chaque événement a un gymnase
  « Principal » qui porte le stock (le stock du menu en est la valeur de départ) ; la caisse
  est « membre + gymnase » ; un pointeur interdit deux caisses ouvertes sur un même
  événement ; les ventes portent leur gymnase. Règles d'accès réécrites et déployées.
  Un événement de l'ancien format affiche « recréez-le » au lieu de planter.
- DÉFAUT RÉEL TROUVÉ ET CORRIGÉ PAR LES TESTS : la suppression d'une association
  s'arrêtait avant la fin (le responsable ne pouvait pas relire la liste des pointeurs de
  caisse) ; règle corrigée et test de règles ajouté.
- Tests : analyse sans erreur, 98 tests de logique et d'écrans, 114 tests de règles,
  15 parcours Android (batterie complète passée d'un seul tenant). Application de recette
  refaite (signature = celle enregistrée pour Google, lancée sur émulateur).
- Limite de modules : 20 sur 24 (ajout de gymnase.dart). Aucune dépendance ajoutée.
- Reste pour clore M1 : essai sur le vrai projet Firebase (voir PLAN_GYMNASES.md).

## 03/10/2026 — Chantier « plusieurs gymnases »
- Cadrage validé par Kinder : même menu, stock distinct par gymnase, plusieurs
  gymnases par événement, caisse rattachée à un gymnase, bilan distinct/commun,
  gestionnaires rattachés, QR code.
- Plan écrit : PLAN_GYMNASES.md (missions M1 à M6) ; décisions 25 à 30 dans
  PROJET_CONTEXTE. Aucun code écrit : exécution dans une nouvelle conversation.

## 01/10/2026
- Cadrage terminé (phases 1 à 3).
- Décisions figées : voir PROJET_CONTEXTE, section 6.
- Points ouverts : socle à confirmer (vérification de Nickel), menu type
  à fournir.
- Socle vérifié sur Nickel : Flutter + Firebase (connexion anonyme,
  maison rejointe par code d'invitation). Décision n°11 ajoutée ; point
  ouvert « socle » retiré.
- Phase 4 terminée : plan en 14 étapes validé par Kinder (voir
  PROJET_CONTEXTE, section 8). Validation par tests automatiques à
  chaque étape, test manuel unique à la fin.
- Étape 1 (caisse minimale, 9 produits génériques) terminée : analyse du
  code sans erreur, 10 tests automatiques réussis. Aucune dépendance
  ajoutée.
- Pause services terminée : projet Firebase créé, base Firestore
  (europe-west3), connexions anonyme et Google activées, application
  Android déclarée avec son empreinte de signature.
- Étape 2 (fondation Firebase) terminée : connexion anonyme vérifiée sur
  émulateur Android (1 utilisateur créé dans le projet), règles
  déployées (accès réservé aux utilisateurs connectés), 4 tests de
  règles + 10 tests de caisse réussis, analyse du code sans erreur.
  Trois dépendances ajoutées (firebase_core, firebase_auth,
  cloud_firestore). Émulateur Android dédié créé pour les tests.
- Étape 3 (association et code) terminée : création, rejoindre par code
  et prénom, régénération du code (l'ancien est refusé), règles d'accès
  déployées. 15 tests de logique, 14 tests de règles et 1 parcours complet
  sur émulateur Android réussis. Défaut trouvé et corrigé : l'écran de
  l'association s'ouvrait avant la confirmation du serveur.
  Dépendance de test ajoutée : integration_test (fournie par Flutter).
- Étape 4 (connexion Google et rôles) terminée : le responsable crée son
  association avec Google (compte rattaché à l'appareil sans perte), un
  nouveau téléphone retrouve son association par Google, fenêtre Google
  fermée = rien n'est créé. Règles : création, changement de code et
  suppression réservés au responsable ; personne ne peut s'attribuer un
  rôle. 15 tests de logique, 20 tests de règles et 3 parcours sur
  émulateur Android réussis, règles déployées. Dépendance ajoutée :
  google_sign_in. Non testé ici : la vraie fenêtre Google (compte réel),
  prévue à la recette finale.
- Point à trancher : le gestionnaire peut-il aussi changer le code ? La
  décision 1 dit « par le responsable », la section 3 dit « mêmes droits
  sauf gestion des gestionnaires ». Appliqué pour l'instant : responsable
  seul.
- Étape 5 (menus) terminée : menus et produits (nom, prix, stock
  facultatif) réservés au responsable et aux gestionnaires ; le bénévole
  n'y a pas accès. 18 tests de logique (dont la saisie des prix), 25 tests
  de règles (droits par rôle, données invalides refusées) et 4 parcours
  sur émulateur Android réussis (créer, remplir, modifier, retrouver après
  réouverture, supprimer ; prix invalide refusé). Règles déployées.
  Les images des produits restent prévues à l'étape 13.
- Étape 6 (événements) terminée : un événement a un nom, une date, un
  menu dont les produits sont copiés, et des modes de paiement parmi une
  liste fixe. Nom, date et modes modifiables tant qu'il est en cours. Le
  bénévole ne voit que les événements en cours. Décisions 12 et 13 ajoutées.
  22 tests de logique, 33 tests de règles et 5 parcours sur émulateur
  Android réussis, règles déployées. Aucune dépendance ajoutée.
- Attention : 17 modules de code sur 20 autorisés. Les étapes 7 à 12 devront
  regrouper des fichiers existants plutôt que d'en ajouter autant.
- Étape 7 (caisse réelle) terminée : le membre ouvre sa caisse sur un
  événement en cours (une caisse par membre), vend avec les produits de
  l'événement, seuls les modes de paiement autorisés sont proposés,
  monnaie à rendre facultative (calculette, rien d'enregistré), stock
  épuisé = avertissement sans blocage. Ventes enregistrées sans attendre le
  réseau, envoyées au retour du réseau (compteur « en attente d'envoi »).
  Décisions 14 et 15 ajoutées. Défaut trouvé et corrigé : l'avertissement
  de stock recouvrait les boutons de paiement (désormais message fixe).
  30 tests de logique et d'écrans, 45 tests de règles et 6 parcours sur
  émulateur Android réussis, dont une coupure du réseau SIMULÉE dans
  l'application (ventes hors réseau puis envoi, stock cumulé exact) et la
  reprise de caisse après réouverture. Règles déployées. Non testé ici :
  une vraie coupure du réseau du téléphone (recette finale).
- Étape 8 (annulations et corrections tracées) terminée : liste « Mes
  ventes », annulation de n'importe quelle vente de sa caisse avec trace
  (qui, quand), la vente reste affichée barrée et sort des totaux, les
  articles reviennent en stock, correction = annulation + ressaisie avec
  lien entre l'ancienne et la nouvelle vente, annulation possible sans
  réseau. La gestion peut annuler une vente d'une autre caisse (règles et
  couche données testées ; son écran arrive à l'étape 11). Décision 16
  ajoutée. 35 tests de logique et d'écrans, 56 tests de règles, 7 parcours
  sur émulateur Android réussis (2 passes consécutives). Défauts de tests
  corrigés : transitions d'écran trop rapides, changement d'appareil avant
  confirmation du serveur. Règles déployées.
- Étape 9 (clôtures) terminée : le bénévole clôture sa caisse (récapitulatif
  par mode de paiement, espèces à remettre, ventes annulées) ; la clôture
  attend l'envoi final de toutes ses ventes puis enregistre le
  récapitulatif ; il peut rouvrir sa caisse (réouverture tracée, récapitulatif
  effacé) ; une caisse clôturée ne vend plus. Un gestionnaire identifié
  clôture l'événement : normale si toutes les caisses sont clôturées, sinon
  forcée (auteur, heure et nombre de caisses non clôturées conservés pour le
  bilan) ; l'événement clôturé est figé et invisible des bénévoles.
  Décisions 17 et 18 ajoutées. 41 tests de logique et d'écrans, 71 tests
  de règles, 9 parcours sur émulateur Android réussis. Règles déployées.
  Limite : le scénario hors réseau est dans son propre fichier de test, car
  après une coupure simulée l'émulateur local renvoie des erreurs internes
  sur les documents concernés (la même écriture passe sans coupure) ; à
  revérifier sur le vrai serveur à la recette finale.
- Étape 10 (membres et gestionnaires) terminée : la liste des membres
  affiche bénévole / gestionnaire en attente / gestionnaire / responsable ;
  le responsable nomme (en attente) ou retire ; la pastille « +1 » apparaît
  sur Paramètres du membre nommé ; il active lui-même avec Google et obtient
  alors les droits de gestion ; en attente il n'a que ceux d'un bénévole ;
  seul le responsable nomme et retire. Décision 19 ajoutée. 44 tests de
  logique et d'écrans, 81 tests de règles, 10 parcours sur émulateur Android
  réussis. Règles déployées. Limite : si le compte Google choisi à
  l'activation est déjà relié à une autre identité, l'activation est refusée
  avec un message (à ne pas confondre avec une panne).
- Étape 11 (suivi en direct) terminée : sur le détail d'un événement, la
  gestion voit en temps réel le total et le nombre de ventes, les quantités
  vendues et le stock restant par produit, et pour chaque caisse son état,
  ses ventes, son total, sa dernière vente ; une caisse ouverte sans
  activité depuis 60 minutes (pas moins) est signalée « silencieuse ».
  La gestion ouvre une caisse et annule une vente sous son nom (écran
  manquant de l'étape 8) ; pas de « corriger » pour elle. Décision 20
  ajoutée. Aucune règle d'accès nouvelle (les droits de lecture de la
  gestion existaient) mais 3 tests de règles ajoutés sur la lecture des
  listes. 57 tests de logique et d'écrans, 84 tests de règles, 11 parcours
  sur émulateur Android réussis.
- Étape 12 (bilan) terminée : depuis l'événement, la gestion ouvre le bilan
  (provisoire en cours, définitif une fois clôturé) : total et nombre de
  ventes, détail par produit (quantité, montant, stock), produits les plus et
  les moins vendus, par mode de paiement, par caisse, par jour, heures de
  pointe par tranche d'une heure (3 plus chargées), ventes annulées listées
  avec leur trace ; calcul sur les ventes non annulées ; clôture forcée
  annoncée (auteur, heure, caisses non clôturées, « des ventes peuvent
  manquer »). Vérifié sur un jeu de ventes dont le résultat a été calculé à
  la main (mêmes chiffres dans le calcul, l'écran et sur Android avec de
  vraies données datées). Décision 21 ajoutée. Aucune règle nouvelle. 76 tests
  de logique et d'écrans, 84 tests de règles, 12 parcours sur émulateur
  Android réussis. 19 modules sur 20.
- Étape 13 (images et menu type) terminée : 14 icônes modèles intégrées
  (liste fixe, identique dans l'application et dans les règles, vérifié par un
  test) ; photo facultative choisie dans la galerie ou prise avec l'appareil,
  réduite à 96 px par le système et stockée avec le produit (30 Ko max, pas
  de service de fichiers ni d'images extérieur) ; l'événement copie les
  images avec les produits, la caisse les affiche même sans réseau ; seule la
  gestion modifie les images ; photo trop lourde refusée avec un message. Menu
  type proposé à la création d'un menu, lu dans assets/menu_type.json (10
  produits génériques avec icônes, remplaçable sans toucher au code).
  Décision 22 ajoutée. Dépendance ajoutée sur accord : image_picker. 89 tests
  de logique et d'écrans, 91 tests de règles, 13 parcours sur émulateur
  Android réussis. Règles déployées. Non testé ici : le vrai choix de photo
  (galerie, appareil photo) sur un téléphone, remplacé par un faux sélecteur ;
  à la recette finale. 19 modules sur 20.
- Étape 14 (recette finale) terminée côté automatique : parcours de recette
  d'un week-end complet (responsable, gestionnaire activé avec Google, deux
  bénévoles, deux jours, menu type, annulation, correction, clôture,
  réouverture, clôture forcée, bilan, coupure de réseau). Les 24 chiffres du
  bilan correspondent au calcul fait à la main. DÉFAUT RÉEL TROUVÉ ET CORRIGÉ :
  sur l'écran d'un événement, faire défiler la page faisait sortir puis revenir
  le suivi en direct, qui plantait en se rebranchant sur un flux déjà utilisé
  (le flux est maintenant réécoutable ; test de non-régression ajouté).
  Nom de l'application sur le téléphone : « Le Comptoir ». En-tête des règles
  remis au propre. Application de recette : recette/le-comptoir-recette.apk
  (49,8 Mo, signature de débogage vérifiée = celle enregistrée pour Google, lancée
  sur émulateur contre le vrai projet). Fiche de test unique : RECETTE.md.
  90 tests de logique et d'écrans, 91 tests de règles, 14 parcours sur émulateur
  Android réussis ; règles déployées. Revue des limites : 19 modules sur 20,
  3 fichiers .md sur 5, aucune structure vide, dépendances accordées seulement.
  Reste pour Kinder : vraie connexion Google, vrai choix de photo, vraie coupure
  de réseau, installation sur un vrai téléphone (voir RECETTE.md).
- Étape 15 (écran Paramètres : code, retrait de membre, suppression de
  l'association) terminée. Paramètres du responsable : nom, code d'accès avec
  « Changer le code » (déplacé depuis l'écran principal), liste des membres
  avec « Retirer de l'association », « Supprimer l'association » (le nom doit
  être retapé ; tout est effacé : menus, événements, caisses, ventes, membres,
  code ; tous les téléphones reviennent à l'accueil ; reprenable si
  interrompue). Règles : suppression en deux temps (drapeau « en cours de
  suppression » posé par le responsable, qui seul autorise l'effacement) ; une
  vente ne se supprime jamais hors suppression de l'association ; la
  suppression du document de l'association exige désormais le drapeau (trou
  corrigé : avant, le responsable pouvait l'effacer seul et laisser des
  données orphelines) ; le responsable retire un membre (jamais lui-même).
  DÉFAUT RÉEL TROUVÉ ET CORRIGÉ PAR LE TEST : la suppression s'arrêtait avant
  d'effacer le code et l'association (relecture de la liste des membres refusée
  une fois le responsable lui-même retiré). Décision 23 ajoutée. Un membre
  retiré ou une association supprimée ramène le téléphone concerné à l'accueil.
  91 tests de logique et d'écrans, 100 tests de règles, 15 parcours sur émulateur
  Android réussis, règles déployées, application de recette refaite
  (recette/le-comptoir-recette.apk, signature vérifiée, lancée sur émulateur).
  RECETTE.md complétée. 19 modules sur 20.
- Corrections demandées après les premiers essais de Kinder (03/10/2026) : (1) plus
  qu'une seule porte d'entrée vers une caisse : l'événement (boutons « Ouvrir la
  caisse » de l'accueil et de l'écran d'erreur supprimés) ; (2) état d'un
  événement visible : pastille « En cours » / « Clôturé » dans la liste et le
  détail, événements en cours d'abord. Décision 24 ajoutée. DÉFAUT RÉEL TROUVÉ ET
  CORRIGÉ : l'écran d'accueil se reconstruisait à chaque événement de connexion
  (ex. renouvellement automatique du jeton) : ce qu'on venait de taper
  disparaissait et un message d'erreur pouvait se perdre ; le suivi de
  l'association est maintenant créé une seule fois par utilisateur. Tests :
  95 tests de logique et d'écrans, 100 tests de règles, 15 parcours Android.
  Outillage : l'émulateur de test tourne maintenant en rendu logiciel
  (swiftshader_indirect, plus stable : le rendu matériel bloquait parfois les
  longs parcours) et les parcours ont une limite de durée (15 min par test).
  Application de recette refaite. Demande en cadrage, non commencée : plusieurs
  gymnases (stocks) par événement, bilan distinct/commun, QR code, gestionnaires
  rattachés à des gymnases.
