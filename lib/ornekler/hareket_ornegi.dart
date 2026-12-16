import 'package:material_ui/material_ui.dart';

// #region hareket_ornegi
class HareketOrnegi extends StatefulWidget {
  const HareketOrnegi({super.key});

  @override
  State<HareketOrnegi> createState() => _HareketOrnegiState();
}

class _HareketOrnegiState extends State<HareketOrnegi> {
  String _son = 'Henüz hareket yok';

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () => setState(() => _son = 'Dokunma'),
            onDoubleTap: () => setState(() => _son = 'Çift dokunma'),
            onLongPress: () => setState(() => _son = 'Uzun basma'),
            child: Container(
              width: 200,
              height: 64,
              color: Theme.of(context).colorScheme.primaryContainer,
              alignment: Alignment.center,
              child: const Text('Dokun, çift dokun ya da basılı tut'),
            ),
          ),
          const SizedBox(height: 16),
          Material(
            child: InkWell(
              onTap: () => setState(() => _son = 'InkWell'),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text('InkWell ile dokun'),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Son hareket: $_son'),
        ],
      ),
    );
  }
}
// #endregion hareket_ornegi
