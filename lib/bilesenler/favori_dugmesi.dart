import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../durum/favoriler_durumu.dart';

// #region favori_dugmesi
class FavoriDugmesi extends StatelessWidget {
  const FavoriDugmesi({super.key, required this.kod});

  final String kod;

  @override
  Widget build(BuildContext context) {
    final favori = context.select<FavorilerDurumu, bool>(
      (durum) => durum.favoriMi(kod),
    );
    return IconButton(
      icon: Icon(favori ? Icons.star : Icons.star_border),
      color: favori ? Theme.of(context).colorScheme.primary : null,
      tooltip: favori ? 'Favorilerden çıkar' : 'Favorilere ekle',
      onPressed: () => context.read<FavorilerDurumu>().degistir(kod),
    );
  }
}
// #endregion favori_dugmesi
