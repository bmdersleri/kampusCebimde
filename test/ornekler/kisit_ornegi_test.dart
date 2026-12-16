import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/ornekler/esnek_ornegi.dart';
import 'package:kampus_cebimde/ornekler/kisit_ornegi.dart';
import 'package:material_ui/material_ui.dart';

import '../ekran_goruntuleri/golden_yardimcisi.dart';

void main() {
  testWidgets('Center içindeki 500 piksellik kutu 360 piksel alır', (
    tester,
  ) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(const KisitOrnegi());

    expect(tester.getSize(find.byType(ColoredBox)), const Size(360, 80));
  });

  testWidgets('köke doğrudan konan kutu bütün ekranı alır', (tester) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(
      const SizedBox(
        width: 500,
        height: 80,
        child: ColoredBox(color: Colors.teal),
      ),
    );

    expect(tester.getSize(find.byType(ColoredBox)), const Size(360, 800));
  });

  testWidgets('Expanded kalan alanı, Flexible istenen boyutu verir', (
    tester,
  ) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: EsnekOrnegi())),
    );

    final kutular = find.descendant(
      of: find.byType(EsnekOrnegi),
      matching: find.byType(ColoredBox),
    );
    expect(tester.getSize(kutular.at(0)), const Size(300, 40));
    expect(tester.getSize(kutular.at(1)), const Size(100, 40));
  });
}
