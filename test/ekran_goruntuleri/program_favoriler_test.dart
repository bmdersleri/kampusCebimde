@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/durum/favoriler_durumu.dart';
import 'package:kampus_cebimde/main.dart';
import 'package:kampus_cebimde/veri/katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/sahte_katalog_kaynagi.dart';
import 'package:kampus_cebimde/yonlendirme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../yardimcilar/bellek_depolari.dart';
import 'golden_yardimcisi.dart';

const _bekleme = Duration(milliseconds: 300);

Future<void> _programiAc(WidgetTester tester, FavorilerDurumu favoriler) async {
  telefonEkraniAyarla(tester);
  final yonlendirici = yonlendiriciOlustur();
  addTearDown(yonlendirici.dispose);
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        Provider<KatalogKaynagi>.value(value: const SahteKatalogKaynagi()),
        ChangeNotifierProvider<FavorilerDurumu>.value(value: favoriler),
      ],
      child: KampusCebimdeUygulamasi(yonlendirici: yonlendirici),
    ),
  );
  await tester.pump(_bekleme);
  await tester.tap(find.widgetWithText(NavigationDestination, 'Program'));
  await tester.pump();
  await tester.pump(_bekleme);
  await tester.pumpAndSettle();
  expect(
    tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
    1,
  );
}

void main() {
  setUpAll(yaziTipleriniYukle);

  testWidgets('programda üç favori güz dersi', (tester) async {
    final favoriler = FavorilerDurumu(BellekFavoriDeposu())
      ..degistir('BLM301')
      ..degistir('BLM307')
      ..degistir('BLM309');
    addTearDown(favoriler.dispose);
    await _programiAc(tester, favoriler);

    expect(find.text('3 ders'), findsOneWidget);
    await expectLater(
      find.byType(KampusCebimdeUygulamasi),
      matchesGoldenFile('goldens/ekran_program_favoriler.png'),
    );
  });

  testWidgets('favori yokken boş program', (tester) async {
    final favoriler = FavorilerDurumu(BellekFavoriDeposu());
    addTearDown(favoriler.dispose);
    await _programiAc(tester, favoriler);

    expect(find.text('Henüz favori ders yok'), findsOneWidget);
    await expectLater(
      find.byType(KampusCebimdeUygulamasi),
      matchesGoldenFile('goldens/ekran_program_bos.png'),
    );
  });
}
