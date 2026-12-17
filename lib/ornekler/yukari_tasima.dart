import 'package:material_ui/material_ui.dart';

class YukariTasimaOrnegi extends StatefulWidget {
  const YukariTasimaOrnegi({super.key});

  @override
  State<YukariTasimaOrnegi> createState() => _YukariTasimaOrnegiState();
}

// #region yukari_tasima
class _YukariTasimaOrnegiState extends State<YukariTasimaOrnegi> {
  final Set<String> _favoriler = {};

  void _degistir(String kod) {
    setState(() {
      if (!_favoriler.remove(kod)) _favoriler.add(kod);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: KatalogPaneli(favoriler: _favoriler, degistir: _degistir),
            ),
            OzetPaneli(favoriler: _favoriler),
          ],
        ),
      ),
    );
  }
}

class KatalogPaneli extends StatelessWidget {
  const KatalogPaneli({
    super.key,
    required this.favoriler,
    required this.degistir,
  });
  final Set<String> favoriler;
  final ValueChanged<String> degistir;

  @override
  Widget build(BuildContext context) => ListView(
    children: [
      for (final kod in ['BLM301', 'BLM303', 'BLM305'])
        ListTile(
          title: Text(kod),
          trailing: IconButton(
            icon: Icon(
              favoriler.contains(kod) ? Icons.star : Icons.star_border,
            ),
            onPressed: () => degistir(kod),
          ),
        ),
    ],
  );
}

class OzetPaneli extends StatelessWidget {
  const OzetPaneli({super.key, required this.favoriler});
  final Set<String> favoriler;

  @override
  Widget build(BuildContext context) =>
      Text('${favoriler.length} favori: $favoriler');
}
// #endregion yukari_tasima
