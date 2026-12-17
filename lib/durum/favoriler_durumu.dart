import 'package:flutter/foundation.dart';

// #region favoriler_durumu
class FavorilerDurumu extends ChangeNotifier {
  final Set<String> _kodlar = {};

  Set<String> get kodlar => Set.unmodifiable(_kodlar);

  bool favoriMi(String kod) => _kodlar.contains(kod);

  void degistir(String kod) {
    if (_kodlar.contains(kod)) {
      _kodlar.remove(kod);
    } else {
      _kodlar.add(kod);
    }
    notifyListeners();
  }
}
// #endregion favoriler_durumu
