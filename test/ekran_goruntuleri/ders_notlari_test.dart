@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/durum/favoriler_durumu.dart';
import 'package:kampus_cebimde/main.dart';
import 'package:kampus_cebimde/model/model.dart';
import 'package:kampus_cebimde/veri/katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/not_deposu.dart';
import 'package:kampus_cebimde/veri/sahte_katalog_kaynagi.dart';
import 'package:kampus_cebimde/yonlendirme.dart';
import 'package:provider/provider.dart';

import '../yardimcilar/bellek_depolari.dart';
import 'golden_yardimcisi.dart';

const _bekleme = Duration(milliseconds: 300);

List<DersNotu> _baslangicNotlari() => [
  DersNotu(
    dersKodu: 'BLM301',
    metin: 'Vize konuları: widget ağacı ve durum.',
    tarih: DateTime(2027, 2, 15, 10, 30),
  ),
  DersNotu(
    dersKodu: 'BLM301',
    metin: 'Proje teslimi 12 Mart; ekran görüntüleri eklenecek.',
    tarih: DateTime(2027, 3, 1, 9),
  ),
];

void main() {
  setUpAll(yaziTipleriniYukle);

  // #region ders_notlari_golden
  testWidgets('ayrıntıda kalıcı notlar', (tester) async {
    telefonEkraniAyarla(tester);
    final yonlendirici = yonlendiriciOlustur();
    addTearDown(yonlendirici.dispose);
    final notlar = BellekNotDeposu(_baslangicNotlari());
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<KatalogKaynagi>.value(value: const SahteKatalogKaynagi()),
          Provider<NotDeposu>.value(value: notlar),
          ChangeNotifierProvider<FavorilerDurumu>(
            create: (_) => FavorilerDurumu(BellekFavoriDeposu()),
          ),
        ],
        child: KampusCebimdeUygulamasi(yonlendirici: yonlendirici),
      ),
    );
    await tester.pump(_bekleme);
    await tester.tap(find.text('Mobil Programlama'));
    await tester.pump();
    await tester.pump(_bekleme);
    await tester.pumpAndSettle();

    expect(find.text('01.03.2027'), findsOneWidget);
    expect(find.text('15.02.2027'), findsOneWidget);
    await expectLater(
      find.byType(KampusCebimdeUygulamasi),
      matchesGoldenFile('goldens/ekran_ders_notlari.png'),
    );
  });
  // #endregion ders_notlari_golden
}
