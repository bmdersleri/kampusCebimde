@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/bilesenler/ders_karti.dart';
import 'package:kampus_cebimde/durum/favoriler_durumu.dart';
import 'package:kampus_cebimde/main.dart';
import 'package:kampus_cebimde/veri/katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/sahte_katalog_kaynagi.dart';
import 'package:kampus_cebimde/yonlendirme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../yardimcilar/bellek_depolari.dart';
import 'golden_yardimcisi.dart';

void main() {
  setUpAll(yaziTipleriniYukle);

  testWidgets('katalog yükleniyor', (tester) async {
    telefonEkraniAyarla(tester);
    final yonlendirici = yonlendiriciOlustur();
    addTearDown(yonlendirici.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<KatalogKaynagi>.value(value: const SahteKatalogKaynagi()),
          ChangeNotifierProvider<FavorilerDurumu>(
            create: (_) => FavorilerDurumu(BellekFavoriDeposu()),
          ),
        ],
        child: KampusCebimdeUygulamasi(yonlendirici: yonlendirici),
      ),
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
    final yonlendirici = yonlendiriciOlustur();
    addTearDown(yonlendirici.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<KatalogKaynagi>.value(value: const SahteKatalogKaynagi()),
          ChangeNotifierProvider<FavorilerDurumu>(
            create: (_) => FavorilerDurumu(BellekFavoriDeposu()),
          ),
        ],
        child: KampusCebimdeUygulamasi(yonlendirici: yonlendirici),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.byIcon(Icons.star_border).first);
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(KampusCebimdeUygulamasi),
      matchesGoldenFile('goldens/ekran_katalog.png'),
    );
  });

  testWidgets('katalog araması sonuç vermediğinde', (tester) async {
    telefonEkraniAyarla(tester);
    final yonlendirici = yonlendiriciOlustur();
    addTearDown(yonlendirici.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<KatalogKaynagi>.value(value: const SahteKatalogKaynagi()),
          ChangeNotifierProvider<FavorilerDurumu>(
            create: (_) => FavorilerDurumu(BellekFavoriDeposu()),
          ),
        ],
        child: KampusCebimdeUygulamasi(yonlendirici: yonlendirici),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    await tester.enterText(find.byType(TextField), 'fizik');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text('Sonuç bulunamadı'), findsOneWidget);
    await expectLater(
      find.byType(KampusCebimdeUygulamasi),
      matchesGoldenFile('goldens/ekran_katalog_bos.png'),
    );
  });

  testWidgets('tablet kataloğunda dersler ızgarada', (tester) async {
    tabletEkraniAyarla(tester);
    final yonlendirici = yonlendiriciOlustur();
    addTearDown(yonlendirici.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<KatalogKaynagi>.value(value: const SahteKatalogKaynagi()),
          ChangeNotifierProvider<FavorilerDurumu>(
            create: (_) => FavorilerDurumu(BellekFavoriDeposu()),
          ),
        ],
        child: KampusCebimdeUygulamasi(yonlendirici: yonlendirici),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(GridView), findsOneWidget);
    expect(find.byType(DersKarti), findsNWidgets(12));
    await expectLater(
      find.byType(KampusCebimdeUygulamasi),
      matchesGoldenFile('goldens/ekran_katalog_tablet.png'),
    );
  });
}
