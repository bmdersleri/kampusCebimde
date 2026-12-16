import 'package:material_ui/material_ui.dart';

// #region bos_durum
class BosDurum extends StatelessWidget {
  const BosDurum({
    super.key,
    required this.simge,
    required this.baslik,
    required this.aciklama,
    this.eylemEtiketi,
    this.eylem,
  });

  final IconData simge;
  final String baslik;
  final String aciklama;
  final String? eylemEtiketi;
  final VoidCallback? eylem;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(simge, size: 48, color: tema.colorScheme.primary),
            const SizedBox(height: 16),
            Text(
              baslik,
              style: tema.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(aciklama, textAlign: TextAlign.center),
            if (eylemEtiketi != null && eylem != null) ...[
              const SizedBox(height: 16),
              FilledButton.tonal(onPressed: eylem, child: Text(eylemEtiketi!)),
            ],
          ],
        ),
      ),
    );
  }
}
// #endregion bos_durum
