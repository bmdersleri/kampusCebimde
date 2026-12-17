import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../bilesenler/bos_durum.dart';
import '../bilesenler/ders_karti.dart';
import '../bilesenler/haftalik_program.dart';
import '../bilesenler/veri_yukleyici.dart';
import '../model/model.dart';
import '../veri/katalog_kaynagi.dart';
import 'katalog_suzgeci.dart';

class KatalogEkrani extends StatefulWidget {
  const KatalogEkrani({super.key});

  @override
  State<KatalogEkrani> createState() => _KatalogEkraniState();
}

class _KatalogEkraniState extends State<KatalogEkrani> {
  // #region katalog_suzgec_durumu
  final _arama = TextEditingController();
  Donem? _donem;

  @override
  void dispose() {
    _arama.dispose();
    super.dispose();
  }

  void _suzgeciTemizle() {
    setState(() {
      _arama.clear();
      _donem = null;
    });
  }

  Widget _suzgecler() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          TextField(
            controller: _arama,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              labelText: 'Ders ara',
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 8),
          SegmentedButton<Donem?>(
            segments: [
              const ButtonSegment(value: null, label: Text('Tümü')),
              ButtonSegment(value: Donem.guz, label: Text(Donem.guz.ad)),
              ButtonSegment(value: Donem.bahar, label: Text(Donem.bahar.ad)),
            ],
            selected: {_donem},
            onSelectionChanged: (secim) => setState(() => _donem = secim.first),
          ),
        ],
      ),
    );
  }
  // #endregion katalog_suzgec_durumu

  // #region katalog_listesi
  Widget _liste(List<Ders> dersler) {
    final konumlar = {
      for (final (sira, ders) in dersler.indexed) ders.kod: sira,
    };

    int? yeniSira(Key anahtar) =>
        anahtar is ValueKey<String> ? konumlar[anahtar.value] : null;

    Widget kart(BuildContext context, int sira) {
      final ders = dersler[sira];
      return DersKarti(
        key: ValueKey(ders.kod),
        ders: ders,
        onTap: () => context.go('/katalog/ders/${ders.kod}'),
      );
    }

    return LayoutBuilder(
      builder: (context, kisitlar) {
        if (kisitlar.maxWidth >= tabletEsigi) {
          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 400,
              mainAxisExtent: 120,
            ),
            itemCount: dersler.length,
            itemBuilder: kart,
            findChildIndexCallback: yeniSira,
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: dersler.length,
          itemBuilder: kart,
          findChildIndexCallback: yeniSira,
        );
      },
    );
  }
  // #endregion katalog_listesi

  // #region katalog_build
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kampüs Cebimde')),
      body: VeriYukleyici<List<Ders>>(
        yukle: () => context.read<KatalogKaynagi>().dersleriGetir(),
        hataMetni: 'Katalog yüklenemedi.',
        builder: (context, dersler) {
          final gorunen = dersleriSuz(
            dersler,
            arama: _arama.text,
            donem: _donem,
          );
          return Column(
            children: [
              _suzgecler(),
              Expanded(
                child: switch ((dersler.isEmpty, gorunen.isEmpty)) {
                  (true, _) => const BosDurum(
                    simge: Icons.school_outlined,
                    baslik: 'Katalogda ders yok',
                    aciklama: 'Kataloğa henüz ders eklenmemiş.',
                  ),
                  (false, true) => BosDurum(
                    simge: Icons.search_off,
                    baslik: 'Sonuç bulunamadı',
                    aciklama: 'Aramayı veya dönemi değiştirerek tekrar dene.',
                    eylemEtiketi: 'Süzgeci temizle',
                    eylem: _suzgeciTemizle,
                  ),
                  (false, false) => _liste(gorunen),
                },
              ),
            ],
          );
        },
      ),
    );
  }
  // #endregion katalog_build
}
