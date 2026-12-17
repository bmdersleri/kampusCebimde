@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/durum/favoriler_durumu.dart';
import 'package:kampus_cebimde/main.dart';
import 'package:kampus_cebimde/model/model.dart';
import 'package:kampus_cebimde/veri/katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/not_deposu.dart';
import 'package:kampus_cebimde/veri/ornek_veri.dart';
import 'package:kampus_cebimde/veri/sahte_katalog_kaynagi.dart';
import 'package:kampus_cebimde/yonlendirme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../yardimcilar/bellek_depolari.dart';
import 'golden_yardimcisi.dart';

const _bekleme = Duration(milliseconds: 300);

FavorilerDurumu _butunGuzDersleri() {
  final favoriler = FavorilerDurumu(BellekFavoriDeposu());
  for (final ders in ornekDersler.donemin(Donem.guz)) {
    favoriler.degistir(ders.kod);
  }
  return favoriler;
}

Future<void> _uygulamayiAc(
  WidgetTester tester,
  FavorilerDurumu Function() favoriler,
) async {
  telefonEkraniAyarla(tester);
  final yonlendirici = yonlendiriciOlustur();
  addTearDown(yonlendirici.dispose);
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        Provider<KatalogKaynagi>.value(value: const SahteKatalogKaynagi()),
        Provider<NotDeposu>.value(value: BellekNotDeposu()),
        ChangeNotifierProvider<FavorilerDurumu>(create: (_) => favoriler()),
      ],
      child: KampusCebimdeUygulamasi(yonlendirici: yonlendirici),
    ),
  );
  await tester.pump(_bekleme);
}

void main() {
  setUpAll(yaziTipleriniYukle);

  testWidgets('katalogdan ders ayrıntısı', (tester) async {
    await _uygulamayiAc(tester, () => FavorilerDurumu(BellekFavoriDeposu()));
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
    await _uygulamayiAc(tester, _butunGuzDersleri);
    await tester.tap(find.widgetWithText(NavigationDestination, 'Program'));
    await tester.pump();
    await tester.pump(_bekleme);
    await tester.pumpAndSettle();

    expect(find.text('Haftalık Program'), findsOneWidget);
    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      1,
    );
    await expectLater(
      find.byType(KampusCebimdeUygulamasi),
      matchesGoldenFile('goldens/ekran_kabuk_program.png'),
    );
  });
}
