import '../model/model.dart';

abstract interface class KatalogKaynagi {
  Future<List<Ders>> dersleriGetir();
  Future<List<Duyuru>> duyurulariGetir();
}
