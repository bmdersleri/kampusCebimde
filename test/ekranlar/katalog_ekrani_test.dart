import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/bilesenler/ders_karti.dart';
import 'package:kampus_cebimde/durum/favoriler_durumu.dart';
import 'package:kampus_cebimde/model/model.dart';
import 'package:kampus_cebimde/veri/katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/ornek_veri.dart';
import 'package:kampus_cebimde/veri/sahte_katalog_kaynagi.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../ekran_goruntuleri/golden_yardimcisi.dart';
import '../yardimcilar/bellek_depolari.dart';
import '../yardimcilar/sayacli_kaynak.dart';
import '../yardimcilar/test_uygulamasi.dart';

class _HataliKaynak implements KatalogKaynagi {
  const _HataliKaynak();

  @override
  Future<List<Ders>> dersleriGetir() =>
      Future.error(Exception('Kaynağa erişilemedi.'));

  @override
  Future<List<Duyuru>> duyurulariGetir() =>
      Future.error(Exception('Kaynağa erişilemedi.'));
}

class _TestKaynagi implements KatalogKaynagi {
  const _TestKaynagi(this.dersler);

  final List<Ders> dersler;

  @override
  Future<List<Ders>> dersleriGetir() async => dersler;

  @override
  Future<List<Duyuru>> duyurulariGetir() async => [];
}

List<Ders> _uzunKatalog() => List.generate(
  2000,
  (i) => Ders(
    kod: 'TST${(i + 1).toString().padLeft(4, '0')}',
    ad: 'Mobil Programlama',
    kredi: 4,
    donem: Donem.guz,
    saatler: const [],
    ogretimUyesi: 'Dr. Aylin Demir',
  ),
);

// #region katalog_testleri
void main() {
  setUpAll(yaziTipleriniYukle);
  late SayacliKaynak kaynak;
  setUp(() {
    kaynak = SayacliKaynak();
  });
  group('yükleme', () {
    testWidgets('katalog yüklenirken ve tamamlandığında', (tester) async {
      telefonEkraniAyarla(tester);
      await tester.pumpWidget(
        testUygulamasi(kaynak: const SahteKatalogKaynagi()),
      );
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Mobil Programlama'), findsNothing);
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.text('Mobil Programlama'), findsOneWidget);
      expect(find.text('BLM301 · 4 kredi'), findsOneWidget);
    });
  });
  // #endregion katalog_testleri

  group('hata ve yeniden deneme', () {
    testWidgets('katalog yüklenemezse hata görünür', (tester) async {
      telefonEkraniAyarla(tester);
      await tester.pumpWidget(testUygulamasi(kaynak: const _HataliKaynak()));
      await tester.pump();
      expect(find.text('Katalog yüklenemedi.'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);
    });

    // #region yeniden_dene_testi
    testWidgets('Yeniden dene kaynağı ikinci kez çağırır', (tester) async {
      final kaynak = SayacliKaynak(hataliCagri: 1);
      await tester.pumpWidget(testUygulamasi(kaynak: kaynak));
      await tester.pumpAndSettle();
      expect(find.text('Dersler alınamadı.'), findsOneWidget);
      expect(kaynak.dersCagrisi, 1);

      await tester.tap(find.text('Yeniden dene'));
      await tester.pumpAndSettle();
      expect(find.text('Mobil Programlama'), findsOneWidget);
      expect(kaynak.dersCagrisi, 2);
    });
    // #endregion yeniden_dene_testi
  });

  group('arama', () {
    testWidgets('arama kaynağı yeniden çağırmaz', (tester) async {
      await tester.pumpWidget(testUygulamasi(kaynak: kaynak));
      await tester.pumpAndSettle();
      expect(kaynak.dersCagrisi, 1);
      await tester.enterText(find.byType(TextField), 'BLM301');
      await tester.pump();
      expect(find.byType(DersKarti), findsOneWidget);
      expect(find.text('Mobil Programlama'), findsOneWidget);
      expect(kaynak.dersCagrisi, 1);
    });
  });
  group('dönem süzgeci', () {
    testWidgets(
      'arama ve dönem seçimi katalogdan görünen dersleri değiştirir',
      (tester) async {
        telefonEkraniAyarla(tester);
        await tester.pumpWidget(testUygulamasi(kaynak: kaynak));
        await tester.pumpAndSettle();
        final arama = find.byType(TextField);
        final kartlar = find.byType(DersKarti);
        await tester.enterText(arama, 'veri');
        await tester.pump();
        expect(
          tester.widgetList<DersKarti>(kartlar).map((kart) => kart.ders.kod),
          ['BLM303', 'BLM310'],
        );
        await tester.enterText(arama, '');
        await tester.tap(find.text('Bahar'));
        await tester.pump();
        expect(tester.widget<DersKarti>(kartlar.first).ders.kod, 'BLM302');
        await tester.tap(find.text('Bahar'));
        await tester.pump();
        expect(
          tester
              .widget<SegmentedButton<Donem?>>(
                find.byType(SegmentedButton<Donem?>),
              )
              .selected,
          {Donem.bahar},
        );
        await tester.enterText(arama, 'fizik');
        await tester.pump();
        expect(find.text('Sonuç bulunamadı'), findsOneWidget);
        await tester.tap(find.text('Süzgeci temizle'));
        await tester.pump();
        expect(tester.widget<TextField>(arama).controller!.text, isEmpty);
        expect(tester.widget<DersKarti>(kartlar.first).ders.kod, 'BLM301');
      },
    );
  });
  group('boş durum', () {
    testWidgets('boş katalogda temizleme eylemi yoktur', (tester) async {
      telefonEkraniAyarla(tester);
      await tester.pumpWidget(testUygulamasi(kaynak: const _TestKaynagi([])));
      await tester.pump();
      expect(find.text('Katalogda ders yok'), findsOneWidget);
      expect(find.byType(FilledButton), findsNothing);
    });
  });

  // #region ekran_boyutu_testi
  group('ekran boyutu', () {
    testWidgets('telefonda liste görünür', (tester) async {
      telefonEkraniAyarla(tester);
      await tester.pumpWidget(testUygulamasi(kaynak: kaynak));
      await tester.pumpAndSettle();
      expect(find.byType(ListView), findsOneWidget);
      expect(find.byType(GridView), findsNothing);
    });
    testWidgets('tablette ızgara görünür', (tester) async {
      tabletEkraniAyarla(tester);
      await tester.pumpWidget(testUygulamasi(kaynak: kaynak));
      await tester.pumpAndSettle();
      expect(find.byType(GridView), findsOneWidget);
    });
  });
  // #endregion ekran_boyutu_testi
  group('uzun katalog', () {
    testWidgets('12 ve 2000 ders için ilk katalog alanı aynı işi yapar', (
      tester,
    ) async {
      telefonEkraniAyarla(tester);
      for (final dersler in [ornekDersler, _uzunKatalog()]) {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpWidget(testUygulamasi(kaynak: _TestKaynagi(dersler)));
        await tester.pump();
        final liste = find.byType(ListView);
        final alan = tester.getRect(liste);
        final kartlar = find.byType(DersKarti, skipOffstage: false);
        final gorunenler = find
            .byType(DersKarti)
            .evaluate()
            .where(
              (kart) => tester
                  .getRect(find.byElementPredicate((e) => e == kart))
                  .overlaps(alan),
            );
        printOnFailure(
          'katalog: ${alan.size}, kart: ${tester.getSize(kartlar.first)}, '
          'kurulu: ${kartlar.evaluate().length}, görünür: ${gorunenler.length}',
        );
        expect(liste, findsOneWidget);
        expect(kartlar, findsNWidgets(8));
        expect(gorunenler, hasLength(6));
      }
    });

    testWidgets('aynı 2000 dersle iki ListView kurucusu ölçülür', (
      tester,
    ) async {
      telefonEkraniAyarla(tester);
      final dersler = _uzunKatalog();
      var olusturulan = 0;
      DersKarti kart(int sira) {
        olusturulan++;
        return DersKarti(ders: dersler[sira]);
      }

      for (final tembel in [false, true]) {
        await tester.pumpWidget(const SizedBox.shrink());
        olusturulan = 0;
        await tester.pumpWidget(
          ChangeNotifierProvider<FavorilerDurumu>(
            create: (_) => FavorilerDurumu(BellekFavoriDeposu()),
            child: MaterialApp(
              home: Scaffold(
                body: tembel
                    ? ListView.builder(
                        itemCount: dersler.length,
                        itemBuilder: (context, i) => kart(i),
                      )
                    : ListView(
                        children: [
                          for (var i = 0; i < dersler.length; i++) kart(i),
                        ],
                      ),
              ),
            ),
          ),
        );
        final kurulu = find.byType(DersKarti, skipOffstage: false);
        printOnFailure(
          'tembel=$tembel, oluşturulan=$olusturulan, kurulu=${kurulu.evaluate().length}',
        );
        expect(olusturulan, tembel ? 11 : 2000);
        expect(kurulu, findsNWidgets(11));
      }
    });
  });
}
