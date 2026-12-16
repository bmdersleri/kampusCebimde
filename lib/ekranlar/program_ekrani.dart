import 'package:material_ui/material_ui.dart';

import '../bilesenler/haftalik_program.dart';
import '../model/model.dart';

// #region program_ekrani
class ProgramEkrani extends StatelessWidget {
  const ProgramEkrani({super.key, required this.dersler});

  final List<Ders> dersler;

  @override
  Widget build(BuildContext context) {
    final (:dersSayisi, :toplamKredi) = dersler.ozet;
    return Scaffold(
      appBar: AppBar(title: const Text('Haftalık Program')),
      body: SafeArea(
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
            Expanded(child: HaftalikProgram(dersler: dersler)),
          ],
        ),
      ),
    );
  }
}
// #endregion program_ekrani
