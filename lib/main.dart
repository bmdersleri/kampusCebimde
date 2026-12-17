import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'tema.dart';
import 'veri/sahte_katalog_kaynagi.dart';
import 'yonlendirme.dart';

// #region uygulama_girisi
void main() {
  final yonlendirici = yonlendiriciOlustur(const SahteKatalogKaynagi());
  runApp(KampusCebimdeUygulamasi(yonlendirici: yonlendirici));
}

class KampusCebimdeUygulamasi extends StatelessWidget {
  const KampusCebimdeUygulamasi({super.key, required this.yonlendirici});

  final GoRouter yonlendirici;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Kampüs Cebimde',
      theme: uygulamaTemasi,
      routerConfig: yonlendirici,
    );
  }
}
// #endregion uygulama_girisi
