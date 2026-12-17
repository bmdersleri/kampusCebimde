import 'package:kampus_cebimde/model/model.dart';
import 'package:kampus_cebimde/veri/favori_deposu.dart';
import 'package:kampus_cebimde/veri/not_deposu.dart';

class BellekFavoriDeposu implements FavoriDeposu {
  BellekFavoriDeposu([Set<String> baslangic = const {}])
    : kayitli = {...baslangic};

  Set<String> kayitli;

  @override
  Future<Set<String>> oku() async => {...kayitli};

  @override
  Future<void> yaz(Set<String> kodlar) async {
    kayitli = {...kodlar};
  }
}

// #region bellek_not_deposu
class BellekNotDeposu implements NotDeposu {
  BellekNotDeposu([List<DersNotu> baslangic = const []]) {
    baslangic.forEach(ekle);
  }

  final List<DersNotu> _notlar = [];
  int _sonId = 0;

  @override
  Future<DersNotu> ekle(DersNotu not) async {
    final kayit = DersNotu(
      id: ++_sonId,
      dersKodu: not.dersKodu,
      metin: not.metin,
      tarih: not.tarih,
    );
    _notlar.add(kayit);
    return kayit;
  }

  @override
  Future<List<DersNotu>> dersinNotlari(String dersKodu) async =>
      [
        for (final not in _notlar)
          if (not.dersKodu == dersKodu) not,
      ]..sort(
        (a, b) =>
            a.tarih == b.tarih ? b.id! - a.id! : b.tarih.compareTo(a.tarih),
      );

  @override
  Future<void> guncelle(DersNotu not) async {
    final sira = _notlar.indexWhere((kayit) => kayit.id == not.id);
    if (sira != -1) _notlar[sira] = not;
  }

  @override
  Future<void> sil(int id) async =>
      _notlar.removeWhere((kayit) => kayit.id == id);
}
// #endregion bellek_not_deposu
