// #region not_dogrula
const int notEnUzun = 500;

String? notuDogrula(String? deger) {
  final metin = deger?.trim() ?? '';
  if (metin.isEmpty) return 'Not boş olamaz.';
  if (metin.length > notEnUzun) {
    return 'Not en fazla $notEnUzun karakter olabilir.';
  }
  return null;
}
// #endregion not_dogrula
