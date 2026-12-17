import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../bilesenler/bos_durum.dart';
import '../bilesenler/duyuru_satiri.dart';
import '../bilesenler/veri_yukleyici.dart';
import '../model/duyuru.dart';
import '../veri/katalog_kaynagi.dart';

// #region duyurular_listesi
class DuyurularEkrani extends StatelessWidget {
  const DuyurularEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Duyurular')),
      body: VeriYukleyici<List<Duyuru>>(
        yukle: () => context.read<KatalogKaynagi>().duyurulariGetir(),
        hataMetni: 'Duyurular yüklenemedi.',
        builder: (context, duyurular) {
          if (duyurular.isEmpty) {
            return const BosDurum(
              simge: Icons.campaign_outlined,
              baslik: 'Henüz duyuru yok',
              aciklama: 'Yeni duyurular yayımlandığında burada görünür.',
            );
          }
          return ListView.separated(
            itemCount: duyurular.length,
            separatorBuilder: (context, i) => const Divider(height: 1),
            itemBuilder: (context, i) => DuyuruSatiri(duyuru: duyurular[i]),
          );
        },
      ),
    );
  }
}
// #endregion duyurular_listesi
