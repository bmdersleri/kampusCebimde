import 'package:kampus_cebimde/model/model.dart';
import 'package:kampus_cebimde/veri/katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/ornek_veri.dart';
import 'package:kampus_cebimde/veri/kaynak_hatasi.dart';

// #region sayacli_kaynak
class SayacliKaynak implements KatalogKaynagi {
  SayacliKaynak({this.hataliCagri = 0});
  final int hataliCagri;
  int dersCagrisi = 0;
  int duyuruCagrisi = 0;

  @override
  Future<List<Ders>> dersleriGetir() async {
    dersCagrisi++;
    if (dersCagrisi <= hataliCagri) {
      throw const KaynakHatasi('Dersler alınamadı.');
    }
    return List.of(ornekDersler);
  }

  @override
  Future<List<Duyuru>> duyurulariGetir() async {
    duyuruCagrisi++;
    return List.of(ornekDuyurular);
  }
}
// #endregion sayacli_kaynak
