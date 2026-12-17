import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'bilesenler/bos_durum.dart';
import 'ekranlar/ders_ayrinti_ekrani.dart';
import 'ekranlar/duyurular_ekrani.dart';
import 'ekranlar/kabuk_ekrani.dart';
import 'ekranlar/katalog_ekrani.dart';
import 'ekranlar/not_ekle_ekrani.dart';
import 'ekranlar/program_ekrani.dart';
import 'veri/katalog_kaynagi.dart';

// #region rota_tablosu
GoRouter yonlendiriciOlustur(KatalogKaynagi kaynak) {
  return GoRouter(
    initialLocation: '/katalog',
    errorBuilder: _sayfaBulunamadi,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, kabuk) => KabukEkrani(kabuk: kabuk),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/katalog',
                builder: (context, state) => KatalogEkrani(kaynak: kaynak),
                routes: [_ayrintiRotasi(kaynak)],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/program',
                builder: (context, state) => ProgramEkrani(kaynak: kaynak),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/duyurular',
                builder: (context, state) => DuyurularEkrani(kaynak: kaynak),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
// #endregion rota_tablosu

// #region ayrinti_rotasi
GoRoute _ayrintiRotasi(KatalogKaynagi kaynak) {
  return GoRoute(
    path: 'ders/:kod',
    builder: (context, state) =>
        DersAyrintiEkrani(kaynak: kaynak, kod: state.pathParameters['kod']!),
    routes: [
      GoRoute(
        path: 'not-ekle',
        builder: (context, state) => NotEkleEkrani(dersKodu: state.pathParameters['kod']!),
      ),
    ],
  );
}

Widget _sayfaBulunamadi(BuildContext context, GoRouterState state) {
  return Scaffold(
    appBar: AppBar(title: const Text('Sayfa bulunamadı')),
    body: BosDurum(
      simge: Icons.link_off,
      baslik: 'Sayfa bulunamadı',
      aciklama: '${state.uri} adresinde bir sayfa yok.',
      eylemEtiketi: 'Kataloğa dön',
      eylem: () => context.go('/katalog'),
    ),
  );
}
// #endregion ayrinti_rotasi
