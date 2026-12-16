import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/bilesenler/ders_blogu.dart';
import 'package:kampus_cebimde/bilesenler/haftalik_program.dart';
import 'package:kampus_cebimde/model/model.dart';
import 'package:kampus_cebimde/tema.dart';
import 'package:kampus_cebimde/veri/ornek_veri.dart';
import 'package:material_ui/material_ui.dart';

import '../ekran_goruntuleri/golden_yardimcisi.dart';

Widget programAlani({required double genislik, required double yukseklik}) {
  return MaterialApp(
    theme: uygulamaTemasi,
    home: Scaffold(
      body: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: genislik,
          height: yukseklik,
          child: HaftalikProgram(dersler: ornekDersler.donemin(Donem.guz)),
        ),
      ),
    ),
  );
}

final Finder dersBloklari = find.descendant(
  of: find.byType(HaftalikProgram),
  matching: find.byType(Positioned),
);

void main() {
  setUpAll(yaziTipleriniYukle);

  // #region program_karar_testi
  testWidgets('tablet ekranında dar alan liste gösterir', (tester) async {
    tabletEkraniAyarla(tester);
    await tester.pumpWidget(programAlani(genislik: 360, yukseklik: 700));

    expect(dersBloklari, findsNothing);
    expect(find.text('Pazartesi'), findsOneWidget);

    final program = tester.element(find.byType(HaftalikProgram));
    expect(MediaQuery.sizeOf(program).width, 1280);
  });
  // #endregion program_karar_testi

  testWidgets('geniş alanda ızgara blokları saate göre yerleşir', (
    tester,
  ) async {
    tabletEkraniAyarla(tester);
    await tester.pumpWidget(programAlani(genislik: 1000, yukseklik: 700));

    expect(dersBloklari, findsNWidgets(8));
    final blm301 = find.widgetWithText(DersBlogu, 'Pzt 09:00–11:00');
    final blm307 = find.widgetWithText(DersBlogu, 'Pzt 13:00–16:00');
    expect(tester.getSize(blm301).height, 112);
    expect(tester.getSize(blm307).height, 168);
    expect(tester.getTopLeft(blm307).dy - tester.getTopLeft(blm301).dy, 224);

    final pazartesi = find.ancestor(of: blm301, matching: find.byType(Stack));
    final ust = tester.getTopLeft(pazartesi.first).dy;
    expect(tester.getTopLeft(blm301).dy - ust, 56);
    expect(tester.getTopLeft(blm307).dy - ust, 280);
  });

  testWidgets('yatay telefonda ızgara taşmaz', (tester) async {
    tabletEkraniAyarla(tester);
    await tester.pumpWidget(programAlani(genislik: 800, yukseklik: 360));

    expect(tester.takeException(), isNull);
    expect(dersBloklari, findsNWidgets(8));
  });
}
