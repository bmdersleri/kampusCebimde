import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/ornekler/hatali_liste.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  // #region hatali_liste_testi
  testWidgets('listeye sınırsız yükseklik verilir', (tester) async {
    final hatalar = <FlutterErrorDetails>[];
    final onceki = FlutterError.onError;
    try {
      FlutterError.onError = hatalar.add;
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: HataliListe())),
      );
    } finally {
      FlutterError.onError = onceki;
    }
    expect(
      hatalar.first.exceptionAsString(),
      contains('Vertical viewport was given unbounded height.'),
    );
  });
  testWidgets('kalan yüksekliğe iki not sığar', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: DuzeltilmisListe())),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('Birinci not'), findsOneWidget);
    expect(find.text('İkinci not'), findsOneWidget);
  });
  // #endregion hatali_liste_testi
}
