import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../bilesenler/bos_durum.dart';
import '../bilesenler/haftalik_program.dart';
import '../bilesenler/veri_yukleyici.dart';
import '../durum/favoriler_durumu.dart';
import '../model/model.dart';
import '../veri/katalog_kaynagi.dart';

class ProgramEkrani extends StatelessWidget {
  const ProgramEkrani({super.key});

  // #region program_ekrani
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Haftalık Program')),
      body: VeriYukleyici<List<Ders>>(
        yukle: () => context.read<KatalogKaynagi>().dersleriGetir(),
        hataMetni: 'Katalog yüklenemedi.',
        builder: (context, dersler) => Consumer<FavorilerDurumu>(
          builder: (context, favoriler, _) {
            final secilen = dersler
                .donemin(Donem.guz)
                .where((ders) => favoriler.favoriMi(ders.kod))
                .toList();
            if (secilen.isEmpty) {
              return BosDurum(
                simge: Icons.star_border,
                baslik: 'Henüz favori ders yok',
                aciklama: 'Katalogda yıldızlanan güz dersleri burada görünür.',
                eylemEtiketi: 'Kataloğa git',
                eylem: () => context.go('/katalog'),
              );
            }
            final (:dersSayisi, :toplamKredi) = secilen.ozet;
            return SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        Chip(label: Text('$dersSayisi ders')),
                        Chip(label: Text('$toplamKredi kredi')),
                      ],
                    ),
                  ),
                  Expanded(child: HaftalikProgram(dersler: secilen)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
  // #endregion program_ekrani
}
