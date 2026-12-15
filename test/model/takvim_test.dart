import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/model/takvim.dart';

void main() {
  group('Gun ve Donem', () {
    test('gün sırası ve adları', () {
      expect(Gun.values.map((g) => g.name), [
        'pazartesi',
        'sali',
        'carsamba',
        'persembe',
        'cuma',
      ]);
      expect(Gun.sali.ad, 'Salı');
      expect(Gun.carsamba.kisaAd, 'Çar');
    });

    test('dönem adı', () {
      expect(Donem.guz.ad, 'Güz');
    });
  });

  group('DersSaati', () {
    test('bitis ve metin', () {
      const s = DersSaati(gun: Gun.pazartesi, baslangic: 9, sure: 2);
      expect(s.bitis, 11);
      expect(s.metin, 'Pzt 09:00–11:00');
    });

    test('ogleden varsayılanları ve süre', () {
      const s = DersSaati.ogleden(gun: Gun.cuma);
      expect(s.baslangic, 13);
      expect(s.sure, 2);
      expect(s.metin, 'Cum 13:00–15:00');
      const u = DersSaati.ogleden(gun: Gun.cuma, sure: 3);
      expect(u.bitis, 16);
    });

    test('aralık dışı değerlerde assert', () {
      // Sabit ifade olmasın diye değişkenle çağrılır.
      var baslangic = 7;
      var sure = 1;
      expect(
        () => DersSaati(gun: Gun.pazartesi, baslangic: baslangic, sure: sure),
        throwsA(isA<AssertionError>()),
      );
      baslangic = 17;
      sure = 2;
      expect(
        () => DersSaati(gun: Gun.pazartesi, baslangic: baslangic, sure: sure),
        throwsA(isA<AssertionError>()),
      );
      baslangic = 9;
      sure = 0;
      expect(
        () => DersSaati(gun: Gun.pazartesi, baslangic: baslangic, sure: sure),
        throwsA(isA<AssertionError>()),
      );
    });

    test('fromJson geçerli girdiyi çözer', () {
      final s = DersSaati.fromJson({
        'gun': 'carsamba',
        'baslangic': 10,
        'sure': 3,
      });
      expect(s.gun, Gun.carsamba);
      expect(s.baslangic, 10);
      expect(s.sure, 3);
    });

    test('fromJson geçersiz girdide yalnızca FormatException atar', () {
      final gecersizler = <Map<String, Object?>>[
        {'gun': 'cumartesi', 'baslangic': 9, 'sure': 2},
        {'gun': 'sali', 'baslangic': '9', 'sure': 2},
        {'gun': 'sali', 'baslangic': 9},
        {'gun': 'sali', 'baslangic': 7, 'sure': 1},
        {'gun': 'sali', 'baslangic': 17, 'sure': 2},
        {'gun': 'sali', 'baslangic': 9, 'sure': 0},
      ];
      for (final json in gecersizler) {
        expect(
          () => DersSaati.fromJson(json),
          throwsFormatException,
          reason: '$json',
        );
      }
    });
  });
}
