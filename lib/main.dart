import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'durum/favoriler_durumu.dart';
import 'tema.dart';
import 'veri/katalog_kaynagi.dart';
import 'veri/ag_katalog_kaynagi.dart';
import 'veri/favori_deposu.dart';
import 'veri/not_deposu.dart';
import 'veri/sqlite_not_deposu.dart';
import 'yonlendirme.dart';

// #region uygulama_girisi
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final favoriler = FavorilerDurumu(PrefsFavoriDeposu());
  await favoriler.yukle();
  final yonlendirici = yonlendiriciOlustur();
  runApp(
    MultiProvider(
      providers: [
        Provider<KatalogKaynagi>.value(value: AgKatalogKaynagi()),
        Provider<NotDeposu>.value(value: SqliteNotDeposu()),
        ChangeNotifierProvider<FavorilerDurumu>.value(value: favoriler),
      ],
      child: KampusCebimdeUygulamasi(yonlendirici: yonlendirici),
    ),
  );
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
