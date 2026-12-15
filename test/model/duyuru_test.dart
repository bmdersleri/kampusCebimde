import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/model/duyuru.dart';
import 'package:kampus_cebimde/model/tarihli.dart';

String etiket(Duyuru d) => switch (d) {
  GenelDuyuru() => 'Genel',
  DersDuyurusu() => 'Ders',
  SinavDuyurusu() => 'Sınav',
};

Map<String, Object?> _genel() => {
  'tur': 'genel',
  'baslik': 'Kayıt yenileme',
  'metin': 'Kayıtlar pazartesi başlar.',
  'tarih': '2027-04-12',
};

Map<String, Object?> _ders() => {
  'tur': 'ders',
  'baslik': 'Ders saati değişti',
  'metin': 'Ders 10:00 da başlayacak.',
  'tarih': '2027-04-12',
  'dersKodu': 'BLM301',
};

Map<String, Object?> _sinav() => {
  'tur': 'sinav',
  'baslik': 'Vize sınavı',
  'metin': 'Sınav salonu belirlendi.',
  'tarih': '2027-04-12',
  'dersKodu': 'BLM301',
  'salon': 'B-204',
};

void main() {
  group('Duyuru.fromJson', () {
    test('genel kaydı çözer', () {
      final d = Duyuru.fromJson(_genel());
      expect(d, isA<GenelDuyuru>());
      expect(d.baslik, 'Kayıt yenileme');
      expect(d.metin, 'Kayıtlar pazartesi başlar.');
      expect(d.tarih, DateTime(2027, 4, 12));
      expect(d.tarihMetni, '12.04.2027');
    });

    test('ders kaydını çözer', () {
      final d = Duyuru.fromJson(_ders());
      expect(d, isA<DersDuyurusu>());
      expect((d as DersDuyurusu).dersKodu, 'BLM301');
      expect(d.tarih, DateTime(2027, 4, 12));
      expect(d.tarihMetni, '12.04.2027');
    });

    test('sınav kaydını çözer', () {
      final d = Duyuru.fromJson(_sinav());
      expect(d, isA<SinavDuyurusu>());
      final s = d as SinavDuyurusu;
      expect(s.dersKodu, 'BLM301');
      expect(s.salon, 'B-204');
      expect(s.tarihMetni, '12.04.2027');
    });

    test('Duyuru Tarihli örneğidir', () {
      expect(Duyuru.fromJson(_genel()), isA<Tarihli>());
    });

    test('geçersiz girdide FormatException atar', () {
      final gecersizler = <Map<String, Object?>>[
        _genel()..['tur'] = 'etkinlik',
        _genel()..remove('tur'),
        _ders()..remove('dersKodu'),
        _sinav()..remove('salon'),
        _genel()..['tarih'] = '12.04.2027',
        _genel()..remove('tarih'),
        _genel()..['baslik'] = 3,
      ];
      for (final json in gecersizler) {
        expect(
          () => Duyuru.fromJson(json),
          throwsFormatException,
          reason: '$json',
        );
      }
    });
  });

  test('switch default olmadan eksiksizdir', () {
    expect(etiket(Duyuru.fromJson(_genel())), 'Genel');
    expect(etiket(Duyuru.fromJson(_ders())), 'Ders');
    expect(etiket(Duyuru.fromJson(_sinav())), 'Sınav');
  });

  test('const kurucular derlenir', () {
    final t = DateTime(2027, 1, 1);
    expect(GenelDuyuru(baslik: 'a', metin: 'b', tarih: t).baslik, 'a');
    expect(
      DersDuyurusu(baslik: 'a', metin: 'b', tarih: t, dersKodu: 'X').dersKodu,
      'X',
    );
    expect(
      SinavDuyurusu(
        baslik: 'a',
        metin: 'b',
        tarih: t,
        dersKodu: 'X',
        salon: 'S',
      ).salon,
      'S',
    );
  });
}
