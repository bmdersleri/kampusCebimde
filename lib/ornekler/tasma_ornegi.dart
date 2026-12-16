import 'package:material_ui/material_ui.dart';

// Kataloğa girmeyen, 360 piksellik telefonda kartı taşıracak uzunlukta bir ad.
const String uzunDersAdi =
    'Bilgisayar Mühendisliğinde Mesleki Uygulamalar ve Etik';

// #region tasma_hatali
class TasmaliKart extends StatelessWidget {
  const TasmaliKart({super.key});

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(uzunDersAdi, style: tema.textTheme.titleMedium),
                Text('BLM499 · 3 kredi', style: tema.textTheme.bodyMedium),
              ],
            ),
            const Icon(Icons.star_border),
          ],
        ),
      ),
    );
  }
}
// #endregion tasma_hatali

// #region tasma_duzeltilmis
class TasmasizKart extends StatelessWidget {
  const TasmasizKart({super.key});

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(uzunDersAdi, style: tema.textTheme.titleMedium),
                  Text('BLM499 · 3 kredi', style: tema.textTheme.bodyMedium),
                ],
              ),
            ),
            const Icon(Icons.star_border),
          ],
        ),
      ),
    );
  }
}
// #endregion tasma_duzeltilmis
