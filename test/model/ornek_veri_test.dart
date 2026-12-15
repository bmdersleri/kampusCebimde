import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/model/model.dart';
import 'package:kampus_cebimde/veri/ornek_veri.dart';

void _saatEsit(DersSaati a, DersSaati b, String yer) {
  expect(a.gun, b.gun, reason: '$yer gun');
  expect(a.baslangic, b.baslangic, reason: '$yer baslangic');
  expect(a.sure, b.sure, reason: '$yer sure');
}

void _dersEsit(Ders a, Ders b) {
  expect(a.kod, b.kod);
  expect(a.ad, b.ad, reason: a.kod);
  expect(a.kredi, b.kredi, reason: a.kod);
  expect(a.donem, b.donem, reason: a.kod);
  expect(a.ogretimUyesi, b.ogretimUyesi, reason: a.kod);
  expect(a.saatler.length, b.saatler.length, reason: a.kod);
  for (var i = 0; i < a.saatler.length; i++) {
    _saatEsit(a.saatler[i], b.saatler[i], '${a.kod}[$i]');
  }
}

void _duyuruEsit(Duyuru a, Duyuru b) {
  expect(a.runtimeType, b.runtimeType, reason: a.baslik);
  expect(a.baslik, b.baslik);
  expect(a.metin, b.metin, reason: a.baslik);
  expect(a.tarih, b.tarih, reason: a.baslik);
  switch ((a, b)) {
    case (DersDuyurusu x, DersDuyurusu y):
      expect(x.dersKodu, y.dersKodu, reason: a.baslik);
    case (SinavDuyurusu x, SinavDuyurusu y):
      expect(x.dersKodu, y.dersKodu, reason: a.baslik);
      expect(x.salon, y.salon, reason: a.baslik);
    case (GenelDuyuru(), GenelDuyuru()):
      break;
    default:
      fail('Tür uyuşmuyor: ${a.baslik}');
  }
}

List<Object?> _oku(String yol) =>
    jsonDecode(File(yol).readAsStringSync(encoding: utf8)) as List<Object?>;

void main() {
  group('örnek veri kısıtları', () {
    test('12 ders: 6 güz, 6 bahar', () {
      expect(ornekDersler, hasLength(12));
      expect(ornekDersler.where((d) => d.donem == Donem.guz), hasLength(6));
      expect(ornekDersler.where((d) => d.donem == Donem.bahar), hasLength(6));
    });

    test('kodlar benzersiz ve ^[A-Z]{3}\\d{3}\$ kalıbında', () {
      final kodlar = ornekDersler.map((d) => d.kod).toList();
      expect(kodlar.toSet(), hasLength(kodlar.length));
      final kalip = RegExp(r'^[A-Z]{3}\d{3}$');
      for (final k in kodlar) {
        expect(kalip.hasMatch(k), isTrue, reason: k);
      }
    });

    test('BLM301 Mobil Programlama, 4 kredi, güz', () {
      final d = ornekDersler.singleWhere((d) => d.kod == 'BLM301');
      expect(d.ad, 'Mobil Programlama');
      expect(d.kredi, 4);
      expect(d.donem, Donem.guz);
    });

    test('en az bir dersin ogretimUyesi null, en az biri iki günlü', () {
      expect(ornekDersler.any((d) => d.ogretimUyesi == null), isTrue);
      expect(
        ornekDersler.any(
          (d) => d.saatler.map((s) => s.gun).toSet().length >= 2,
        ),
        isTrue,
      );
    });

    test('öğretim üyesi adları kurgusal unvanlı biçimde', () {
      final kalip = RegExp(
        r'^(Prof\. Dr\.|Doç\. Dr\.|Dr\. Öğr\. Üyesi) '
        r'[A-ZÇĞİÖŞÜ]\. [A-ZÇĞİÖŞÜ][a-zçğıöşü]+$',
      );
      for (final d in ornekDersler.where((d) => d.ogretimUyesi != null)) {
        expect(kalip.hasMatch(d.ogretimUyesi!), isTrue, reason: d.kod);
      }
    });

    test('aynı dönemde saat çakışması yok', () {
      for (final donem in Donem.values) {
        final dersler = ornekDersler.where((d) => d.donem == donem).toList();
        for (var i = 0; i < dersler.length; i++) {
          for (var j = i + 1; j < dersler.length; j++) {
            for (final a in dersler[i].saatler) {
              for (final b in dersler[j].saatler) {
                if (a.gun != b.gun) continue;
                final kesisir =
                    a.baslangic < b.baslangic + b.sure &&
                    b.baslangic < a.baslangic + a.sure;
                expect(
                  kesisir,
                  isFalse,
                  reason: '${dersler[i].kod} / ${dersler[j].kod}',
                );
              }
            }
          }
        }
      }
    });

    test('6 duyuru, her türden en az bir, tarihleri 2027', () {
      expect(ornekDuyurular, hasLength(6));
      expect(ornekDuyurular.whereType<GenelDuyuru>(), isNotEmpty);
      expect(ornekDuyurular.whereType<DersDuyurusu>(), isNotEmpty);
      expect(ornekDuyurular.whereType<SinavDuyurusu>(), isNotEmpty);
      for (final d in ornekDuyurular) {
        expect(d.tarih.year, 2027, reason: d.baslik);
      }
    });

    test('duyurular tarih sırasında saklanır', () {
      for (var i = 1; i < ornekDuyurular.length; i++) {
        expect(
          ornekDuyurular[i].tarih.isBefore(ornekDuyurular[i - 1].tarih),
          isFalse,
          reason: ornekDuyurular[i].baslik,
        );
      }
    });

    test('duyuru tarihleri dersin dönemiyle uyumlu (2026-27)', () {
      const guzAylari = {9, 10, 11, 12, 1};
      const baharAylari = {2, 3, 4, 5, 6};
      for (final d in ornekDuyurular) {
        final kod = switch (d) {
          DersDuyurusu(:final dersKodu) => dersKodu,
          SinavDuyurusu(:final dersKodu) => dersKodu,
          GenelDuyuru() => null,
        };
        final Donem? donem;
        if (kod != null) {
          donem = ornekDersler.singleWhere((x) => x.kod == kod).donem;
        } else if (d.baslik.contains('Güz')) {
          donem = Donem.guz;
        } else if (d.baslik.contains('Bahar')) {
          donem = Donem.bahar;
        } else {
          donem = null;
        }
        if (donem == null) continue;
        final aylar = donem == Donem.guz ? guzAylari : baharAylari;
        expect(aylar, contains(d.tarih.month), reason: d.baslik);
      }
    });

    test('kopuk başvuru yok: dersKodu ornekDersler içinde', () {
      final kodlar = ornekDersler.map((d) => d.kod).toSet();
      for (final d in ornekDuyurular) {
        final kod = switch (d) {
          DersDuyurusu(:final dersKodu) => dersKodu,
          SinavDuyurusu(:final dersKodu) => dersKodu,
          GenelDuyuru() => null,
        };
        if (kod != null) {
          expect(kodlar, contains(kod), reason: d.baslik);
        }
      }
    });
  });

  group('JSON ↔ Dart', () {
    test('veri/dersler.json ornekDersler ile aynı', () {
      final ham = _oku('veri/dersler.json');
      final dersler = [
        for (final o in ham) Ders.fromJson(o as Map<String, Object?>),
      ];
      expect(dersler, hasLength(ornekDersler.length));
      for (var i = 0; i < dersler.length; i++) {
        _dersEsit(dersler[i], ornekDersler[i]);
      }
    });

    test('veri/duyurular.json ornekDuyurular ile aynı', () {
      final ham = _oku('veri/duyurular.json');
      final duyurular = [
        for (final o in ham) Duyuru.fromJson(o as Map<String, Object?>),
      ];
      expect(duyurular, hasLength(ornekDuyurular.length));
      for (var i = 0; i < duyurular.length; i++) {
        _duyuruEsit(duyurular[i], ornekDuyurular[i]);
      }
    });

    for (final yol in ['veri/dersler.json', 'veri/duyurular.json']) {
      test('$yol BOM ve CR içermez, mojibake yok', () {
        final bayt = File(yol).readAsBytesSync();
        expect(bayt.take(3).toList(), isNot([0xEF, 0xBB, 0xBF]));
        expect(bayt, isNot(contains(0x0D)));
        expect(utf8.decode(bayt), isNot(contains('Ã')));
      });
    }
  });
}
