@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/main.dart';
import 'package:kampus_cebimde/veri/sahte_katalog_kaynagi.dart';
import 'package:kampus_cebimde/yonlendirme.dart';
import 'package:material_ui/material_ui.dart';

import 'golden_yardimcisi.dart';

const _bekleme = Duration(milliseconds: 300);

Future<void> _uygulamayiAc(WidgetTester tester) async {
  telefonEkraniAyarla(tester);
  final yonlendirici = yonlendiriciOlustur(const SahteKatalogKaynagi());
  addTearDown(yonlendirici.dispose);
  await tester.pumpWidget(KampusCebimdeUygulamasi(yonlendirici: yonlendirici));
  await tester.pump(_bekleme);
}

void main() {
  setUpAll(yaziTipleriniYukle);

  testWidgets('katalogdan ders ayrıntısı', (tester) async {
    await _uygulamayiAc(tester);
    await tester.tap(find.text('Mobil Programlama'));
    await tester.pump();
    await tester.pump(_bekleme);
    await tester.pumpAndSettle();

    expect(find.text('Bu derse henüz not eklenmedi.'), findsOneWidget);
    await expectLater(
      find.byType(KampusCebimdeUygulamasi),
      matchesGoldenFile('goldens/ekran_ders_ayrinti.png'),
    );
  });

  testWidgets('kabukta Program sekmesi', (tester) async {
    await _uygulamayiAc(tester);
    await tester.tap(find.widgetWithText(NavigationDestination, 'Program'));
    await tester.pump();
    await tester.pump(_bekleme);
    await tester.pumpAndSettle();

    expect(find.text('Haftalık Program'), findsOneWidget);
    expect(tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex, 1);
    await expectLater(
      find.byType(KampusCebimdeUygulamasi),
      matchesGoldenFile('goldens/ekran_kabuk_program.png'),
    );
  });
}
