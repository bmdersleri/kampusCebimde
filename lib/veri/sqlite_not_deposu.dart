import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../model/model.dart';
import 'not_deposu.dart';

class SqliteNotDeposu implements NotDeposu {
  SqliteNotDeposu({DatabaseFactory? fabrika, String? yol})
    : _verilenFabrika = fabrika,
      _dosyaYolu = yol;

  final DatabaseFactory? _verilenFabrika;
  final String? _dosyaYolu;

  // #region tablo_olustur
  Future<Database>? _acilis;

  Future<Database> _veritabani() => _acilis ??= _ac();

  Future<Database> _ac() async {
    final fabrika = _verilenFabrika ?? databaseFactory;
    final yol =
        _dosyaYolu ??
        p.join(await fabrika.getDatabasesPath(), 'kampus_cebimde.db');
    return fabrika.openDatabase(
      yol,
      options: OpenDatabaseOptions(version: 1, onCreate: _tabloyuOlustur),
    );
  }

  Future<void> _tabloyuOlustur(Database db, int surum) async {
    await db.execute(
      'CREATE TABLE notlar (id INTEGER PRIMARY KEY AUTOINCREMENT, '
      'ders_kodu TEXT NOT NULL, metin TEXT NOT NULL, tarih TEXT NOT NULL)',
    );
  }
  // #endregion tablo_olustur

  // #region satir_donusumu
  Map<String, Object?> _satir(DersNotu not) => {
    if (not.id != null) 'id': not.id,
    'ders_kodu': not.dersKodu,
    'metin': not.metin,
    'tarih': not.tarih.toIso8601String(),
  };

  DersNotu _not(Map<String, Object?> satir) => DersNotu(
    id: satir['id'] as int,
    dersKodu: satir['ders_kodu'] as String,
    metin: satir['metin'] as String,
    tarih: DateTime.parse(satir['tarih'] as String),
  );
  // #endregion satir_donusumu

  // #region not_ekle
  @override
  Future<DersNotu> ekle(DersNotu not) async {
    final db = await _veritabani();
    final id = await db.insert('notlar', _satir(not));
    return DersNotu(
      id: id,
      dersKodu: not.dersKodu,
      metin: not.metin,
      tarih: not.tarih,
    );
  }
  // #endregion not_ekle

  // #region notlari_sorgula
  @override
  Future<List<DersNotu>> dersinNotlari(String dersKodu) async {
    final db = await _veritabani();
    final satirlar = await db.query(
      'notlar',
      where: 'ders_kodu = ?',
      whereArgs: [dersKodu],
      orderBy: 'tarih DESC, id DESC',
    );
    return [for (final satir in satirlar) _not(satir)];
  }
  // #endregion notlari_sorgula

  // #region not_guncelle_sil
  @override
  Future<void> guncelle(DersNotu not) async {
    final db = await _veritabani();
    await db.update(
      'notlar',
      _satir(not),
      where: 'id = ?',
      whereArgs: [not.id],
    );
  }

  @override
  Future<void> sil(int id) async {
    final db = await _veritabani();
    await db.delete('notlar', where: 'id = ?', whereArgs: [id]);
  }
  // #endregion not_guncelle_sil

  // Arayüzde yok; testler her testten sonra veritabanını bununla kapatır.
  Future<void> kapat() async {
    final acilis = _acilis;
    _acilis = null;
    if (acilis != null) {
      final db = await acilis;
      await db.close();
    }
  }
}
