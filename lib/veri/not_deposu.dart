import '../model/model.dart';

// #region not_deposu
abstract interface class NotDeposu {
  Future<List<DersNotu>> dersinNotlari(String dersKodu);
  Future<DersNotu> ekle(DersNotu not);
  Future<void> guncelle(DersNotu not);
  Future<void> sil(int id);
}
// #endregion not_deposu
