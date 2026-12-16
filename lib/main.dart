import 'package:material_ui/material_ui.dart';

import 'ekranlar/katalog_ekrani.dart';
import 'tema.dart';
import 'veri/katalog_kaynagi.dart';
import 'veri/sahte_katalog_kaynagi.dart';

// #region uygulama_girisi
void main() {
  runApp(const KampusCebimdeUygulamasi(kaynak: SahteKatalogKaynagi()));
}

class KampusCebimdeUygulamasi extends StatelessWidget {
  const KampusCebimdeUygulamasi({super.key, required this.kaynak});

  final KatalogKaynagi kaynak;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kampüs Cebimde',
      theme: uygulamaTemasi,
      home: KatalogEkrani(kaynak: kaynak),
    );
  }
}
// #endregion uygulama_girisi
