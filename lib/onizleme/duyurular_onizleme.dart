import 'package:material_ui/material_ui.dart';

import '../ekranlar/duyurular_ekrani.dart';
import '../tema.dart';
import '../veri/sahte_katalog_kaynagi.dart';

// #region duyurular_onizleme
void main() {
  runApp(
    MaterialApp(
      title: 'Kampüs Cebimde',
      theme: uygulamaTemasi,
      home: const DuyurularEkrani(kaynak: SahteKatalogKaynagi()),
    ),
  );
}
// #endregion duyurular_onizleme
