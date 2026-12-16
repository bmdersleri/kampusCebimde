import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/ornekler/tasma_ornegi.dart';
import 'package:kampus_cebimde/tema.dart';
import 'package:material_ui/material_ui.dart';

import '../ekran_goruntuleri/golden_yardimcisi.dart';

Widget _sar(Widget kart) {
  return MaterialApp(
    theme: uygulamaTemasi,
    home: Scaffold(body: Column(children: [kart])),
  );
}

double _genislik(WidgetTester tester, Type kart, Type icerik) {
  final bulucu = find.descendant(
    of: find.byType(kart),
    matching: find.byType(icerik),
  );
  return tester.getSize(bulucu).width;
}

void main() {
  setUpAll(yaziTipleriniYukle);

  testWidgets('Expanded olmadan kart sağdan taşar', (tester) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(_sar(const TasmaliKart()));

    final hata = tester.takeException();
    expect(hata, isA<FlutterError>());
    final ileti = hata.toString();
    expect(ileti, contains('overflowed'));
    expect(ileti, contains('on the right'));
    expect(
      ileti,
      contains('A RenderFlex overflowed by 110 pixels on the right.'),
    );
    expect(_genislik(tester, TasmaliKart, Row), 320);
  });

  testWidgets('Expanded ile kart taşmaz', (tester) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(_sar(const TasmasizKart()));

    expect(tester.takeException(), isNull);
    expect(_genislik(tester, TasmasizKart, Column), 296);
  });
}
