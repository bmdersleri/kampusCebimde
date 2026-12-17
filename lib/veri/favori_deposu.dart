import 'package:shared_preferences/shared_preferences.dart';

// #region favori_deposu
abstract interface class FavoriDeposu {
  Future<Set<String>> oku();
  Future<void> yaz(Set<String> kodlar);
}
// #endregion favori_deposu

// #region prefs_favori_deposu
class PrefsFavoriDeposu implements FavoriDeposu {
  static const String _anahtar = 'favori_dersler';

  final SharedPreferencesAsync _tercihler = SharedPreferencesAsync();

  @override
  Future<Set<String>> oku() async {
    final kodlar = await _tercihler.getStringList(_anahtar);
    return {...?kodlar};
  }

  @override
  Future<void> yaz(Set<String> kodlar) =>
      _tercihler.setStringList(_anahtar, kodlar.toList());
}
// #endregion prefs_favori_deposu
