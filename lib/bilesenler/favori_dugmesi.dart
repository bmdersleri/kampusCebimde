import 'package:material_ui/material_ui.dart';

// #region favori_dugmesi
class FavoriDugmesi extends StatefulWidget {
  const FavoriDugmesi({super.key});

  @override
  State<FavoriDugmesi> createState() => _FavoriDugmesiState();
}

class _FavoriDugmesiState extends State<FavoriDugmesi> {
  bool _favori = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(_favori ? Icons.star : Icons.star_border),
      color: _favori ? Theme.of(context).colorScheme.primary : null,
      tooltip: _favori ? 'Favorilerden çıkar' : 'Favorilere ekle',
      onPressed: () => setState(() => _favori = !_favori),
    );
  }
}
// #endregion favori_dugmesi
