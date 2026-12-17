import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/ekranlar/katalog_suzgeci.dart';
import 'package:kampus_cebimde/model/model.dart';
import 'package:kampus_cebimde/veri/ornek_veri.dart';

void main() {
  // #region turkce_arama_regresyon
  group('Türkçe arama regresyonu', () {
    test('Türkçe I ve İ arama için dönüştürülür', () {
      expect(aramaBicimi('AĞLARI'), 'ağları');
      expect(aramaBicimi('İŞLETİM'), 'işletim');
    });
    test('AĞLARI yalnızca BLM309 dersini bulur', () {
      expect(dersleriSuz(ornekDersler, arama: 'AĞLARI').map((d) => d.kod), [
        'BLM309',
      ]);
    });
    test('işletim yalnızca BLM305 dersini bulur', () {
      expect(dersleriSuz(ornekDersler, arama: 'işletim').map((d) => d.kod), [
        'BLM305',
      ]);
    });
  });
  // #endregion turkce_arama_regresyon

  test('varsayılan küçük harf dönüşümü AĞLARI aramasını karşılamaz', () {
    expect('İşletim'.toLowerCase(), 'işletim');
    expect('İşletim'.toLowerCase().length, 7);
    expect('I'.toLowerCase(), 'i');
    expect('AĞLARI'.toLowerCase(), 'ağlari');
    expect(
      ornekDersler.where(
        (ders) => ders.ad.toLowerCase().contains('AĞLARI'.toLowerCase()),
      ),
      isEmpty,
    );
  });

  test('dersler sırayı koruyarak dönem, ad ve koda göre süzülür', () {
    final sonuc = dersleriSuz(ornekDersler);
    expect(sonuc, hasLength(12));
    expect(sonuc, orderedEquals(ornekDersler));
    expect(dersleriSuz(ornekDersler, donem: Donem.bahar), hasLength(6));
    expect(dersleriSuz(ornekDersler, donem: Donem.guz), hasLength(6));
    expect(
      dersleriSuz(
        ornekDersler,
        arama: 'AĞLARI',
        donem: Donem.guz,
      ).map((ders) => ders.kod),
      ['BLM309'],
    );
    expect(dersleriSuz(ornekDersler, arama: ' veri ').map((ders) => ders.kod), [
      'BLM303',
      'BLM310',
    ]);
    expect(dersleriSuz(ornekDersler, arama: 'blm30'), hasLength(9));
    expect(dersleriSuz(ornekDersler, arama: 'zeka'), isEmpty);
  });
}
