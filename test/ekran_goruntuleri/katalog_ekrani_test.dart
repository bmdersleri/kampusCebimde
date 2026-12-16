@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/main.dart';
import 'package:kampus_cebimde/veri/sahte_katalog_kaynagi.dart';
import 'package:material_ui/material_ui.dart';

import 'golden_yardimcisi.dart';

void main() {
  setUpAll(yaziTipleriniYukle);

  testWidgets('katalog yükleniyor', (tester) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(
      const KampusCebimdeUygulamasi(kaynak: SahteKatalogKaynagi()),
    );
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await expectLater(
      find.byType(KampusCebimdeUygulamasi),
      matchesGoldenFile('goldens/ekran_katalog_yukleniyor.png'),
    );
    await tester.pump(const Duration(milliseconds: 100));
  });

  testWidgets('katalog: ilk dersin yıldızı dolu', (tester) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(
      const KampusCebimdeUygulamasi(kaynak: SahteKatalogKaynagi()),
    );
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.byIcon(Icons.star_border).first);
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(KampusCebimdeUygulamasi),
      matchesGoldenFile('goldens/ekran_katalog.png'),
    );
  });
}
