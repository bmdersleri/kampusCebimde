import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/bilesenler/ders_karti.dart';
import 'package:kampus_cebimde/ornekler/anahtar_ornegi.dart';
import 'package:material_ui/material_ui.dart';

import '../ekran_goruntuleri/golden_yardimcisi.dart';

void main() {
  for (final anahtarli in [false, true]) {
    testWidgets('yer değiştiren iki kart, anahtarli=$anahtarli', (
      tester,
    ) async {
      telefonEkraniAyarla(tester);
      await tester.pumpWidget(AnahtarOrnegi(anahtarli: anahtarli));
      await tester.tap(find.byIcon(Icons.star_border).first);
      await tester.pump();
      await tester.tap(find.text('Yer değiştir'));
      await tester.pump();
      final kartlar = find.byType(DersKarti);
      expect(tester.widget<DersKarti>(kartlar.first).ders.kod, 'BLM303');
      expect(tester.widget<DersKarti>(kartlar.last).ders.kod, 'BLM301');
      expect(
        find.descendant(
          of: anahtarli ? kartlar.last : kartlar.first,
          matching: find.byIcon(Icons.star),
        ),
        findsOneWidget,
      );
    });
  }
}
