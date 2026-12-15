import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/veri/katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/ornek_veri.dart';
import 'package:kampus_cebimde/veri/sahte_katalog_kaynagi.dart';

void main() {
  group('SahteKatalogKaynagi', () {
    const KatalogKaynagi k = SahteKatalogKaynagi(gecikme: Duration.zero);

    test(
      'dersleriGetir 12 ders döndürür, sıra ornekDersler ile aynıdır',
      () async {
        final dersler = await k.dersleriGetir();
        expect(dersler, hasLength(12));
        expect(
          dersler.map((d) => d.kod).toList(),
          ornekDersler.map((d) => d.kod).toList(),
        );
      },
    );

    test('duyurulariGetir 6 duyuru döndürür', () async {
      expect(await k.duyurulariGetir(), hasLength(6));
    });

    test('dönen liste değiştirilebilir ve kaynağı etkilemez', () async {
      final dersler = await k.dersleriGetir();
      expect(
        () => dersler.sort((a, b) => b.kod.compareTo(a.kod)),
        returnsNormally,
      );
      expect(dersler.clear, returnsNormally);
      expect(await k.dersleriGetir(), hasLength(12));

      final duyurular = await k.duyurulariGetir();
      expect(duyurular.clear, returnsNormally);
      expect(await k.duyurulariGetir(), hasLength(6));
    });

    test('varsayılan gecikme 300 ms', () {
      expect(
        const SahteKatalogKaynagi().gecikme,
        const Duration(milliseconds: 300),
      );
    });
  });
}
