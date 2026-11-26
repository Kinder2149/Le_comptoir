import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:le_comptoir/partage.dart';

// Remise des fichiers : « Enregistrer sur le téléphone » ou « Partager ».
void main() {
  final octets = Uint8List.fromList([1, 2, 3]);

  group('remettreFichier', () {
    test('choix Enregistrer : le fichier part au sélecteur de dossier', () async {
      final appels = <String>[];
      await remettreFichier(
        'a.xlsx', octets, 'application/x',
        demanderChoix: () async => ChoixRemise.enregistrer,
        enregistrer: (n, o) async {
          appels.add('enregistrer:$n:${o.length}');
          return '/dossier/$n';
        },
        partager: (n, o, m) async => appels.add('partager'),
      );
      expect(appels, ['enregistrer:a.xlsx:3']);
    });

    test('choix Partager : le fichier part à la feuille de partage', () async {
      final appels = <String>[];
      await remettreFichier(
        'a.xlsx', octets, 'application/x',
        demanderChoix: () async => ChoixRemise.partager,
        enregistrer: (n, o) async {
          appels.add('enregistrer');
          return null;
        },
        partager: (n, o, m) async => appels.add('partager:$n:$m'),
      );
      expect(appels, ['partager:a.xlsx:application/x']);
    });

    test('feuille refermée : rien ne se passe, aucune erreur', () async {
      var appels = 0;
      await remettreFichier(
        'a.xlsx', octets, 'application/x',
        demanderChoix: () async => null,
        enregistrer: (n, o) async {
          appels++;
          return null;
        },
        partager: (n, o, m) async => appels++,
      );
      expect(appels, 0);
    });

    test('choix du dossier annulé : silence, aucune erreur', () async {
      await remettreFichier(
        'a.xlsx', octets, 'application/x',
        demanderChoix: () async => ChoixRemise.enregistrer,
        enregistrer: (n, o) async => null,
      );
    });

    test('une vraie erreur remonte à l\'écran appelant', () async {
      expect(
        remettreFichier(
          'a.xlsx', octets, 'application/x',
          demanderChoix: () async => ChoixRemise.enregistrer,
          enregistrer: (n, o) async => throw StateError('disque plein'),
        ),
        throwsStateError,
      );
    });
  });

  testWidgets('la feuille propose les deux actions', (tester) async {
    await tester.pumpWidget(MaterialApp(
      navigatorKey: cleNavigateur,
      home: const Scaffold(body: SizedBox()),
    ));
    final futur = demanderChoixRemise();
    await tester.pumpAndSettle();
    expect(find.text('Enregistrer sur le téléphone'), findsOneWidget);
    expect(find.text('Partager'), findsOneWidget);
    await tester.tap(find.byKey(const Key('remise-enregistrer')));
    await tester.pumpAndSettle();
    expect(await futur, ChoixRemise.enregistrer);
  });
}
