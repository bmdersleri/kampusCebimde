import 'package:material_ui/material_ui.dart';

import '../bilesenler/ders_karti.dart';
import '../model/model.dart';
import '../veri/katalog_kaynagi.dart';

class KatalogEkrani extends StatefulWidget {
  const KatalogEkrani({super.key, required this.kaynak});

  final KatalogKaynagi kaynak;

  @override
  State<KatalogEkrani> createState() => _KatalogEkraniState();
}

class _KatalogEkraniState extends State<KatalogEkrani> {
  // #region katalog_durumu
  List<Ders>? _dersler;
  String? _hata;

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  Future<void> _yukle() async {
    try {
      final dersler = await widget.kaynak.dersleriGetir();
      if (!mounted) return;
      setState(() => _dersler = dersler);
    } on Exception {
      if (!mounted) return;
      setState(() => _hata = 'Katalog yüklenemedi.');
    }
  }
  // #endregion katalog_durumu

  // #region katalog_build
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kampüs Cebimde')),
      body: switch ((_dersler, _hata)) {
        (_, final String hata) => Center(child: Text(hata)),
        (final List<Ders> dersler, null) => ListView(
          padding: const EdgeInsets.all(8),
          children: [for (final ders in dersler) DersKarti(ders: ders)],
        ),
        (null, null) => const Center(child: CircularProgressIndicator()),
      },
    );
  }
  // #endregion katalog_build
}
