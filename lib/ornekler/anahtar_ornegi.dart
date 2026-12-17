import 'package:material_ui/material_ui.dart';

import '../bilesenler/ders_karti.dart';
import '../model/model.dart';
import '../tema.dart';
import '../veri/ornek_veri.dart';

// #region anahtar_ornegi
class AnahtarOrnegi extends StatefulWidget {
  const AnahtarOrnegi({super.key, required this.anahtarli});

  final bool anahtarli;

  @override
  State<AnahtarOrnegi> createState() => _AnahtarOrnegiState();
}

class _AnahtarOrnegiState extends State<AnahtarOrnegi> {
  List<Ders> _dersler = [ornekDersler[0], ornekDersler[1]];

  void _yerDegistir() {
    setState(() {
      _dersler = [_dersler[1], _dersler[0]];
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: uygulamaTemasi,
      home: Scaffold(
        appBar: AppBar(title: const Text('Anahtar')),
        body: Column(
          children: [
            for (final ders in _dersler)
              DersKarti(
                key: widget.anahtarli ? ValueKey(ders.kod) : null,
                ders: ders,
                yildiz: const YerelYildiz(),
              ),
            FilledButton(
              onPressed: _yerDegistir,
              child: const Text('Yer değiştir'),
            ),
          ],
        ),
      ),
    );
  }
}
// #endregion anahtar_ornegi

class YerelYildiz extends StatefulWidget {
  const YerelYildiz({super.key});

  @override
  State<YerelYildiz> createState() => _YerelYildizState();
}

class _YerelYildizState extends State<YerelYildiz> {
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
