import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

/// Clé du navigateur de l'appli : la remise des fichiers s'en sert pour ouvrir sa
/// feuille de choix sans avoir à connaître l'écran appelant.
final GlobalKey<NavigatorState> cleNavigateur = GlobalKey<NavigatorState>();

/// Les deux façons de remettre un fichier à la personne.
enum ChoixRemise { enregistrer, partager }

/// Montre la feuille du bas à deux choix. Rend null si la personne la referme.
/// Remplaçable dans les tests.
typedef DemandeChoix = Future<ChoixRemise?> Function();

/// Enregistre le fichier là où la personne le décide (sélecteur de dossier du
/// système). Rend le chemin, ou null si la personne annule.
typedef Enregistreur = Future<String?> Function(
    String nomFichier, Uint8List octets);

/// Envoie le fichier à la feuille de partage d'Android.
typedef PartageDirect = Future<void> Function(
    String nomFichier, Uint8List octets, String typeMime);

Future<ChoixRemise?> demanderChoixRemise() async {
  final contexte = cleNavigateur.currentContext;
  if (contexte == null) return ChoixRemise.partager;
  return showModalBottomSheet<ChoixRemise>(
    context: contexte,
    builder: (c) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            key: const Key('remise-enregistrer'),
            leading: const Icon(Icons.save_alt),
            title: const Text('Enregistrer sur le téléphone'),
            onTap: () => Navigator.pop(c, ChoixRemise.enregistrer),
          ),
          ListTile(
            key: const Key('remise-partager'),
            leading: const Icon(Icons.share),
            title: const Text('Partager'),
            onTap: () => Navigator.pop(c, ChoixRemise.partager),
          ),
        ],
      ),
    ),
  );
}

/// Le sélecteur de dossier du système (aucune permission de stockage demandée).
Future<String?> enregistrerSurTelephone(
    String nomFichier, Uint8List octets) {
  return FilePicker.saveFile(
    dialogTitle: 'Enregistrer sur le téléphone',
    fileName: nomFichier,
    bytes: octets,
  );
}

Future<void> partagerDirect(
    String nomFichier, Uint8List octets, String typeMime) async {
  await Share.shareXFiles(
    [XFile.fromData(octets, mimeType: typeMime, name: nomFichier)],
    fileNameOverrides: [nomFichier],
    subject: nomFichier,
  );
}

/// Remise commune : propose « Enregistrer sur le téléphone » ou « Partager ».
/// Fermer la feuille ou annuler le choix du dossier ne fait rien et n'affiche
/// aucune erreur ; une vraie erreur remonte à l'écran appelant.
Future<void> remettreFichier(
  String nomFichier,
  Uint8List octets,
  String typeMime, {
  DemandeChoix demanderChoix = demanderChoixRemise,
  Enregistreur enregistrer = enregistrerSurTelephone,
  PartageDirect partager = partagerDirect,
}) async {
  final choix = await demanderChoix();
  switch (choix) {
    case ChoixRemise.enregistrer:
      await enregistrer(nomFichier, octets);
    case ChoixRemise.partager:
      await partager(nomFichier, octets, typeMime);
    case null:
      return;
  }
}

/// Remet un fichier texte à l'utilisateur (enregistrement ou feuille de partage
/// d'Android : Drive, messagerie, tableur…). Remplaçable dans les tests.
typedef Partageur = Future<void> Function(String nomFichier, String contenu);

Future<void> partagerFichierTexte(String nomFichier, String contenu) =>
    remettreFichier(
        nomFichier, Uint8List.fromList(utf8.encode(contenu)), 'text/plain');

/// Remet un fichier binaire (classeur Excel) à l'utilisateur. Remplaçable dans les tests.
typedef PartageurOctets = Future<void> Function(
    String nomFichier, Uint8List octets, String typeMime);

Future<void> partagerFichier(
        String nomFichier, Uint8List octets, String typeMime) =>
    remettreFichier(nomFichier, octets, typeMime);
