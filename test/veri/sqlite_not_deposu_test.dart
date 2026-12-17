import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/model/model.dart';
import 'package:kampus_cebimde/veri/sqlite_not_deposu.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  // #region sqlite_testi
  late SqliteNotDeposu depo;

  setUpAll(sqfliteFfiInit);

  setUp(() {
    depo = SqliteNotDeposu(
      fabrika: databaseFactoryFfi,
      yol: inMemoryDatabasePath,
    );
  });

  tearDown(() => depo.kapat());

  test('ekle kimlik verir ve Türkçe metni korur', () async {
    final ilk = await depo.ekle(
      DersNotu(
        dersKodu: 'BLM301',
        metin: 'Vize konuları: widget ağacı ve durum.',
        tarih: DateTime(2027, 2, 15, 10, 30),
      ),
    );
    final ikinci = await depo.ekle(
      DersNotu(
        dersKodu: 'BLM305',
        metin: 'Ödev: süreç çizelgeleme.',
        tarih: DateTime(2027, 2, 16),
      ),
    );
    expect(ilk.id, 1);
    expect(ikinci.id, 2);
    final notlar = await depo.dersinNotlari('BLM301');
    expect(notlar.single.metin, 'Vize konuları: widget ağacı ve durum.');
  });
  // #endregion sqlite_testi

  test(
    'dersinNotlari yalnızca o dersin notlarını en yeniden eskiye verir',
    () async {
      await depo.ekle(
        DersNotu(
          dersKodu: 'BLM301',
          metin: 'Birinci',
          tarih: DateTime(2027, 2, 15, 10, 30),
        ),
      );
      await depo.ekle(
        DersNotu(
          dersKodu: 'BLM305',
          metin: 'Başka ders',
          tarih: DateTime(2027, 2, 20),
        ),
      );
      await depo.ekle(
        DersNotu(
          dersKodu: 'BLM301',
          metin: 'Üçüncü',
          tarih: DateTime(2027, 3, 1, 9),
        ),
      );
      await depo.ekle(
        DersNotu(
          dersKodu: 'BLM301',
          metin: 'İkinci',
          tarih: DateTime(2027, 2, 15, 10, 30),
        ),
      );

      final notlar = await depo.dersinNotlari('BLM301');
      expect(
        [for (final not in notlar) not.metin],
        ['Üçüncü', 'İkinci', 'Birinci'],
      );
    },
  );

  test('guncelle metni değiştirir', () async {
    final not = await depo.ekle(
      DersNotu(dersKodu: 'BLM301', metin: 'Eski', tarih: DateTime(2027, 2, 15)),
    );
    await depo.guncelle(
      DersNotu(id: not.id, dersKodu: 'BLM301', metin: 'Yeni', tarih: not.tarih),
    );
    final notlar = await depo.dersinNotlari('BLM301');
    expect(notlar.single.metin, 'Yeni');
    expect(notlar.single.id, not.id);
  });

  test('sil kaydı kaldırır', () async {
    final not = await depo.ekle(
      DersNotu(
        dersKodu: 'BLM301',
        metin: 'Silinecek',
        tarih: DateTime(2027, 2, 15),
      ),
    );
    await depo.sil(not.id!);
    expect(await depo.dersinNotlari('BLM301'), isEmpty);
  });

  test('tırnak içeren ders kodu boş liste döndürür', () async {
    await depo.ekle(
      DersNotu(dersKodu: 'BLM301', metin: 'Not', tarih: DateTime(2027, 2, 15)),
    );
    expect(await depo.dersinNotlari("BLM301' OR '1'='1"), isEmpty);
  });

  test('tarih gidiş-dönüşte eşittir', () async {
    final tarih = DateTime(2027, 2, 15, 10, 30);
    await depo.ekle(DersNotu(dersKodu: 'BLM301', metin: 'Not', tarih: tarih));
    final notlar = await depo.dersinNotlari('BLM301');
    expect(notlar.single.tarih, tarih);
  });

  test('kapatılan bellek içi veritabanı yeniden boş açılır', () async {
    await depo.ekle(
      DersNotu(dersKodu: 'BLM301', metin: 'Not', tarih: DateTime(2027, 2, 15)),
    );
    await depo.kapat();
    expect(await depo.dersinNotlari('BLM301'), isEmpty);
  });
}
