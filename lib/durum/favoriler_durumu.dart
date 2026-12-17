import 'package:flutter/foundation.dart';

import '../veri/favori_deposu.dart';

// #region favoriler_durumu
class FavorilerDurumu extends ChangeNotifier {
  FavorilerDurumu(this._depo);

  final FavoriDeposu _depo;
  final Set<String> _kodlar = {};

  Set<String> get kodlar => Set.unmodifiable(_kodlar);

  bool favoriMi(String kod) => _kodlar.contains(kod);

  Future<void> yukle() async {
    final kayitli = await _depo.oku();
    _kodlar
      ..clear()
      ..addAll(kayitli);
    notifyListeners();
  }

  Future<void> degistir(String kod) async {
    if (_kodlar.contains(kod)) {
      _kodlar.remove(kod);
    } else {
      _kodlar.add(kod);
    }
    notifyListeners();
    await _depo.yaz({..._kodlar});
  }
}
// #endregion favoriler_durumu
