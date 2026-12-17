import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/durum/favoriler_durumu.dart';
import 'package:kampus_cebimde/main.dart';
import 'package:kampus_cebimde/veri/katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/not_deposu.dart';
import 'package:kampus_cebimde/veri/sahte_katalog_kaynagi.dart';
import 'package:kampus_cebimde/yonlendirme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'bellek_depolari.dart';

// #region test_uygulamasi
Widget testUygulamasi({
  KatalogKaynagi kaynak = const SahteKatalogKaynagi(gecikme: Duration.zero),
  NotDeposu? notDeposu,
  FavorilerDurumu? favoriler,
}) {
  final yonlendirici = yonlendiriciOlustur();
  addTearDown(yonlendirici.dispose);
  final durum = favoriler ?? FavorilerDurumu(BellekFavoriDeposu());
  if (favoriler == null) addTearDown(durum.dispose);
  return MultiProvider(
    providers: [
      Provider<KatalogKaynagi>.value(value: kaynak),
      Provider<NotDeposu>.value(value: notDeposu ?? BellekNotDeposu()),
      ChangeNotifierProvider<FavorilerDurumu>.value(value: durum),
    ],
    child: KampusCebimdeUygulamasi(yonlendirici: yonlendirici),
  );
}
// #endregion test_uygulamasi
