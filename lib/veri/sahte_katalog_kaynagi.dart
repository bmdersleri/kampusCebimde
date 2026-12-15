import '../model/model.dart';
import 'katalog_kaynagi.dart';
import 'ornek_veri.dart';

class SahteKatalogKaynagi implements KatalogKaynagi {
  const SahteKatalogKaynagi({this.gecikme = const Duration(milliseconds: 300)});

  final Duration gecikme;

  @override
  Future<List<Ders>> dersleriGetir() =>
      Future.delayed(gecikme, () => List.of(ornekDersler));

  @override
  Future<List<Duyuru>> duyurulariGetir() =>
      Future.delayed(gecikme, () => List.of(ornekDuyurular));
}
