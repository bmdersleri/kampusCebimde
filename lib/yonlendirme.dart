import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'bilesenler/bos_durum.dart';
import 'ekranlar/ders_ayrinti_ekrani.dart';
import 'ekranlar/duyurular_ekrani.dart';
import 'ekranlar/kabuk_ekrani.dart';
import 'ekranlar/katalog_ekrani.dart';
import 'ekranlar/not_ekle_ekrani.dart';
import 'ekranlar/program_ekrani.dart';

// #region rota_tablosu
GoRouter yonlendiriciOlustur() {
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
                builder: (context, state) => const KatalogEkrani(),
                routes: [_ayrintiRotasi()],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/program',
                builder: (context, state) => const ProgramEkrani(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/duyurular',
                builder: (context, state) => const DuyurularEkrani(),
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
GoRoute _ayrintiRotasi() {
  return GoRoute(
    path: 'ders/:kod',
    builder: (context, state) =>
        DersAyrintiEkrani(kod: state.pathParameters['kod']!),
    routes: [
      GoRoute(
        path: 'not-ekle',
        builder: (context, state) =>
            NotEkleEkrani(dersKodu: state.pathParameters['kod']!),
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
