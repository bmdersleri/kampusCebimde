import 'package:material_ui/material_ui.dart';

import '../bilesenler/haftalik_program.dart';
import '../bilesenler/veri_yukleyici.dart';
import '../model/model.dart';
import '../veri/katalog_kaynagi.dart';

// #region program_ekrani
class ProgramEkrani extends StatelessWidget {
  const ProgramEkrani({super.key, required this.kaynak});

  final KatalogKaynagi kaynak;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Haftalık Program')),
      body: VeriYukleyici<List<Ders>>(
        yukle: kaynak.dersleriGetir,
        hataMetni: 'Katalog yüklenemedi.',
        builder: (context, dersler) {
          final guzDersleri = dersler.donemin(Donem.guz);
          final (:dersSayisi, :toplamKredi) = guzDersleri.ozet;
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
                Expanded(child: HaftalikProgram(dersler: guzDersleri)),
              ],
            ),
          );
        },
      ),
    );
  }
}
// #endregion program_ekrani
