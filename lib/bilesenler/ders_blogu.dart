import 'package:material_ui/material_ui.dart';

import '../model/model.dart';

// #region ders_blogu
class DersBlogu extends StatelessWidget {
  const DersBlogu({super.key, required this.ders, required this.saat});

  final Ders ders;
  final DersSaati saat;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final renk = tema.colorScheme.onPrimaryContainer;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: tema.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ders.kod,
              style: tema.textTheme.labelLarge?.copyWith(color: renk),
            ),
            Text(
              ders.ad,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: renk),
            ),
            Text(
              saat.metin,
              style: tema.textTheme.bodySmall?.copyWith(color: renk),
            ),
          ],
        ),
      ),
    );
  }
}
// #endregion ders_blogu
