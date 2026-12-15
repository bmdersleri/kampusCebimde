String _iki(int n) => n.toString().padLeft(2, '0');

mixin Tarihli {
  DateTime get tarih;

  String get tarihMetni =>
      '${_iki(tarih.day)}.${_iki(tarih.month)}.${tarih.year}';
}
