import '../model/model.dart';

// #region arama_bicimi
String aramaBicimi(String metin) =>
    metin.replaceAll('I', 'ı').replaceAll('İ', 'i').toLowerCase();
// #endregion arama_bicimi

// #region dersleri_suz
List<Ders> dersleriSuz(List<Ders> dersler, {String arama = '', Donem? donem}) {
  final aranan = aramaBicimi(arama.trim());
  return [
    for (final ders in dersler)
      if ((donem == null || ders.donem == donem) &&
          (aramaBicimi(ders.ad).contains(aranan) ||
              aramaBicimi(ders.kod).contains(aranan)))
        ders,
  ];
}
// #endregion dersleri_suz
