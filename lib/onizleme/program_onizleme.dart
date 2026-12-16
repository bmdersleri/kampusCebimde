import 'package:material_ui/material_ui.dart';

import '../ekranlar/program_ekrani.dart';
import '../model/model.dart';
import '../tema.dart';
import '../veri/ornek_veri.dart';

// Bölüm 9'da ekranlar arası geçiş gelince bu dosya silinir.
// #region program_onizleme
void main() {
  runApp(
    MaterialApp(
      title: 'Kampüs Cebimde',
      theme: uygulamaTemasi,
      home: ProgramEkrani(dersler: ornekDersler.donemin(Donem.guz)),
    ),
  );
}
// #endregion program_onizleme
