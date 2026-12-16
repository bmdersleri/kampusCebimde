import 'package:material_ui/material_ui.dart';

import '../model/model.dart';
import 'ders_blogu.dart';

// #region program_karar
const double tabletEsigi = 600;

class HaftalikProgram extends StatelessWidget {
  const HaftalikProgram({super.key, required this.dersler});

  final List<Ders> dersler;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, kisitlar) {
        if (kisitlar.maxWidth < tabletEsigi) {
          return _GunListesi(dersler: dersler);
        }
        return _ProgramIzgarasi(dersler: dersler);
      },
    );
  }
}
// #endregion program_karar

// #region gun_listesi
class _GunListesi extends StatelessWidget {
  const _GunListesi({required this.dersler});

  final List<Ders> dersler;

  @override
  Widget build(BuildContext context) {
    final baslikStili = Theme.of(context).textTheme.titleMedium;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final gun in Gun.values) ...[
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 8),
              child: Text(gun.ad, style: baslikStili),
            ),
            for (final ders in dersler.gunun(gun))
              for (final saat in ders.saatler)
                if (saat.gun == gun)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: DersBlogu(ders: ders, saat: saat),
                  ),
          ],
        ],
      ),
    );
  }
}
// #endregion gun_listesi

// #region program_izgarasi
const double saatYuksekligi = 56;
const double _baslikYuksekligi = 32;

class _ProgramIzgarasi extends StatelessWidget {
  const _ProgramIzgarasi({required this.dersler});

  final List<Ders> dersler;

  @override
  Widget build(BuildContext context) {
    final etiketStili = Theme.of(context).textTheme.bodySmall;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 56,
            child: Column(
              children: [
                const SizedBox(height: _baslikYuksekligi),
                for (var saat = 8; saat < 18; saat++)
                  SizedBox(
                    height: saatYuksekligi,
                    child: Text('$saat:00'.padLeft(5, '0'), style: etiketStili),
                  ),
              ],
            ),
          ),
          for (final gun in Gun.values)
            Expanded(
              child: Column(
                children: [
                  SizedBox(height: _baslikYuksekligi, child: Text(gun.ad)),
                  SizedBox(
                    height: 10 * saatYuksekligi,
                    child: Stack(
                      children: [
                        for (final ders in dersler.gunun(gun))
                          for (final saat in ders.saatler)
                            if (saat.gun == gun)
                              Positioned(
                                top: (saat.baslangic - 8) * saatYuksekligi,
                                height: saat.sure * saatYuksekligi,
                                left: 2,
                                right: 2,
                                child: DersBlogu(ders: ders, saat: saat),
                              ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
// #endregion program_izgarasi
