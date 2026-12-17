import 'dart:convert';

import '../model/model.dart';

// #region json_siniri
int hamToplamKredi(String metin) {
  final kayitlar = jsonDecode(metin) as List<dynamic>;
  var toplam = 0;
  for (final kayit in kayitlar) {
    toplam += kayit['kredi'] as int;
  }
  return toplam;
}

int modelToplamKredi(String metin) {
  final kayitlar = jsonDecode(metin) as List<Object?>;
  final dersler = [
    for (final kayit in kayitlar) Ders.fromJson(kayit as Map<String, Object?>),
  ];
  return dersler.toplamKredi;
}
// #endregion json_siniri
