import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:le_comptoir/partage.dart';

// A1 (N2) : enregistrement réel d'un fichier par le sélecteur du téléphone, puis
// relecture. Le choix du dossier est validé depuis l'extérieur (adb). Sans capture.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Enregistrer sur le téléphone : le fichier est écrit et relisible',
      (tester) async {
    final octets = Uint8List.fromList('liste de courses\n2 x pain\n'.codeUnits);
    final chemin = await tester.runAsync(
        () => enregistrerSurTelephone('a1-liste-de-courses.txt', octets));
    // ignore: avoid_print
    print('A1_CHEMIN=$chemin');
    expect(chemin, isNotNull);
    final relu = await tester.runAsync(() => File(chemin!).readAsBytes());
    expect(relu, octets);
  }, timeout: const Timeout(Duration(minutes: 4)));
}
