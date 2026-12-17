import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../durum/favoriler_durumu.dart';
import '../veri/favori_deposu.dart';

// #region izleme_okuma
typedef CizimKaydi = void Function(String ad);

class IzleyenSayac extends StatelessWidget {
  const IzleyenSayac({super.key, required this.cizildi});

  final CizimKaydi cizildi;

  @override
  Widget build(BuildContext context) {
    cizildi('izleyen');
    final durum = context.watch<FavorilerDurumu>();
    return Text('${durum.kodlar.length} favori');
  }
}

class SecenYildiz extends StatelessWidget {
  const SecenYildiz({super.key, required this.kod, required this.cizildi});

  final String kod;
  final CizimKaydi cizildi;

  @override
  Widget build(BuildContext context) {
    cizildi('secen');
    final favori = context.select<FavorilerDurumu, bool>(
      (durum) => durum.favoriMi(kod),
    );
    return Icon(favori ? Icons.star : Icons.star_border);
  }
}

class OkuyanDugme extends StatelessWidget {
  const OkuyanDugme({super.key, required this.kod, required this.cizildi});

  final String kod;
  final CizimKaydi cizildi;

  @override
  Widget build(BuildContext context) {
    cizildi('okuyan $kod');
    return TextButton(
      onPressed: () => context.read<FavorilerDurumu>().degistir(kod),
      child: Text(kod),
    );
  }
}
// #endregion izleme_okuma

class IzlemeOkumaOrnegi extends StatelessWidget {
  const IzlemeOkumaOrnegi({super.key, required this.cizildi});

  final CizimKaydi cizildi;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FavorilerDurumu(_BosFavoriDeposu()),
      child: MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              IzleyenSayac(cizildi: cizildi),
              SecenYildiz(kod: 'BLM301', cizildi: cizildi),
              OkuyanDugme(kod: 'BLM301', cizildi: cizildi),
              OkuyanDugme(kod: 'BLM303', cizildi: cizildi),
            ],
          ),
        ),
      ),
    );
  }
}

class _BosFavoriDeposu implements FavoriDeposu {
  @override
  Future<Set<String>> oku() async => <String>{};

  @override
  Future<void> yaz(Set<String> kodlar) async {}
}
