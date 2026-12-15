import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/model/ders.dart';
import 'package:kampus_cebimde/model/takvim.dart';

Map<String, Object?> _kayit() => {
  'kod': 'BLM301',
  'ad': 'Mobil Programlama',
  'kredi': 4,
  'donem': 'guz',
  'saatler': [
    {'gun': 'pazartesi', 'baslangic': 9, 'sure': 2},
  ],
  'ogretimUyesi': 'Dr. Öğr. Üyesi A. Yılmaz',
};

void main() {
  group('Ders', () {
    test('const kurucu derlenir', () {
      const d = Ders(
        kod: 'BLM301',
        ad: 'Mobil Programlama',
        kredi: 4,
        donem: Donem.guz,
        saatler: [],
      );
      expect(d.ogretimUyesi, isNull);
    });

    test('fromJson geçerli kaydı çözer', () {
      final d = Ders.fromJson(_kayit());
      expect(d.kod, 'BLM301');
      expect(d.ad, 'Mobil Programlama');
      expect(d.kredi, 4);
      expect(d.donem, Donem.guz);
      expect(d.saatler.single.metin, 'Pzt 09:00–11:00');
      expect(d.ogretimUyesi, 'Dr. Öğr. Üyesi A. Yılmaz');
    });

    test('ogretimUyesi anahtarı yoksa ya da null ise null olur', () {
      final yok = _kayit()..remove('ogretimUyesi');
      expect(Ders.fromJson(yok).ogretimUyesi, isNull);
      final bos = _kayit()..['ogretimUyesi'] = null;
      expect(Ders.fromJson(bos).ogretimUyesi, isNull);
    });

    test('iki saatli kayıtta sıra korunur', () {
      final k = _kayit()
        ..['saatler'] = [
          {'gun': 'sali', 'baslangic': 13, 'sure': 2},
          {'gun': 'cuma', 'baslangic': 9, 'sure': 1},
        ];
      final d = Ders.fromJson(k);
      expect(d.saatler.length, 2);
      expect(d.saatler[0].gun, Gun.sali);
      expect(d.saatler[1].gun, Gun.cuma);
    });

    test('saatler değiştirilemez', () {
      final d = Ders.fromJson(_kayit());
      expect(() => d.saatler.add(d.saatler.first), throwsUnsupportedError);
    });

    test('fromJson geçersiz girdide yalnızca FormatException atar', () {
      final gecersizler = <Map<String, Object?>>[
        _kayit()..remove('kod'),
        _kayit()..['kredi'] = '4',
        _kayit()..['kredi'] = 4.0,
        _kayit()..['donem'] = 'yaz',
        _kayit()..['saatler'] = 'x',
        _kayit()..['saatler'] = [42],
        _kayit()
          ..['saatler'] = [
            {'gun': 'cumartesi', 'baslangic': 9, 'sure': 2},
          ],
        _kayit()..['ogretimUyesi'] = 5,
      ];
      for (final json in gecersizler) {
        expect(
          () => Ders.fromJson(json),
          throwsFormatException,
          reason: '$json',
        );
      }
    });
  });
}
