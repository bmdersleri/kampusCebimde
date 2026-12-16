import 'package:material_ui/material_ui.dart';

import '../ekranlar/not_ekle_ekrani.dart';
import '../tema.dart';
import '../veri/ornek_veri.dart';

// Bölüm 9'da ekranlar arası geçiş gelince bu dosya silinir.
// #region not_ekle_onizleme
void main() {
  runApp(
    MaterialApp(
      title: 'Kampüs Cebimde',
      theme: uygulamaTemasi,
      home: NotEkleEkrani(ders: ornekDersler.first),
    ),
  );
}
// #endregion not_ekle_onizleme
