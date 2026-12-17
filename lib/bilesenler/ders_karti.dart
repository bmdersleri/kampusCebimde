import 'package:material_ui/material_ui.dart';

import '../model/model.dart';
import 'favori_dugmesi.dart';

// #region ders_karti
class DersKarti extends StatelessWidget {
  const DersKarti({super.key, required this.ders, this.onTap, this.yildiz});

  final Ders ders;
  final VoidCallback? onTap;
  final Widget? yildiz;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final ikincilStil = tema.textTheme.bodyMedium?.copyWith(
      color: tema.colorScheme.onSurfaceVariant,
    );
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(ders.ad, style: tema.textTheme.titleMedium),
                    Text(
                      '${ders.kod} · ${ders.kredi} kredi',
                      style: ikincilStil,
                    ),
                    Text(ders.ogretimUyesi ?? 'Atanmadı', style: ikincilStil),
                  ],
                ),
              ),
              yildiz ?? FavoriDugmesi(kod: ders.kod),
            ],
          ),
        ),
      ),
    );
  }
}
// #endregion ders_karti
