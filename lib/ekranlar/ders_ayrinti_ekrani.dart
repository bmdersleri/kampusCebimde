import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../bilesenler/bos_durum.dart';
import '../bilesenler/favori_dugmesi.dart';
import '../bilesenler/veri_yukleyici.dart';
import '../model/model.dart';
import '../veri/katalog_kaynagi.dart';

class DersAyrintiEkrani extends StatefulWidget {
  const DersAyrintiEkrani({super.key, required this.kod});

  final String kod;

  @override
  State<DersAyrintiEkrani> createState() => _DersAyrintiEkraniState();
}

class _DersAyrintiEkraniState extends State<DersAyrintiEkrani> {
  final List<DersNotu> _notlar = [];

  // #region ayrinti_bul
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.kod)),
      body: VeriYukleyici<List<Ders>>(
        yukle: () => context.read<KatalogKaynagi>().dersleriGetir(),
        hataMetni: 'Katalog yüklenemedi.',
        builder: (context, dersler) {
          final ders = dersler.where((d) => d.kod == widget.kod).firstOrNull;
          if (ders == null) {
            return BosDurum(
              simge: Icons.search_off,
              baslik: 'Ders bulunamadı',
              aciklama: '${widget.kod} kodlu bir ders katalogda yok.',
              eylemEtiketi: 'Kataloğa dön',
              eylem: () => context.go('/katalog'),
            );
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      ders.ad,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  FavoriDugmesi(kod: ders.kod),
                ],
              ),
              Text('${ders.kod} · ${ders.kredi} kredi · ${ders.donem.ad}'),
              Text(ders.ogretimUyesi ?? 'Atanmadı'),
              for (final saat in ders.saatler) Text(saat.metin),
              const Divider(),
              Text('Notlar', style: Theme.of(context).textTheme.titleMedium),
              if (_notlar.isEmpty)
                const Text('Bu derse henüz not eklenmedi.')
              else
                for (final not in _notlar)
                  ListTile(
                    title: Text(not.metin),
                    subtitle: Text(not.tarihMetni),
                  ),
              FilledButton.icon(
                onPressed: _notEkle,
                icon: const Icon(Icons.note_add_outlined),
                label: const Text('Not ekle'),
              ),
            ],
          );
        },
      ),
    );
  }
  // #endregion ayrinti_bul

  // #region not_ekle_sonucu
  Future<void> _notEkle() async {
    final not = await context.push<DersNotu>(
      '/katalog/ders/${widget.kod}/not-ekle',
    );
    if (not == null || !mounted) return;

    setState(() => _notlar.add(not));
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Not kaydedildi.')));
  }
  // #endregion not_ekle_sonucu
}
