import 'package:material_ui/material_ui.dart';

// #region veri_yukleyici
class VeriYukleyici<T> extends StatefulWidget {
  const VeriYukleyici({
    super.key,
    required this.yukle,
    required this.builder,
    this.hataMetni = 'Veriler yüklenemedi.',
  });

  final Future<T> Function() yukle;
  final Widget Function(BuildContext, T) builder;
  final String hataMetni;

  @override
  State<VeriYukleyici<T>> createState() => _VeriYukleyiciState<T>();
}

class _VeriYukleyiciState<T> extends State<VeriYukleyici<T>> {
  T? _veri;
  String? _hata;

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  Future<void> _yukle() async {
    try {
      final veri = await widget.yukle();
      if (!mounted) return;
      setState(() => _veri = veri);
    } on Exception {
      if (!mounted) return;
      setState(() => _hata = widget.hataMetni);
    }
  }

  @override
  Widget build(BuildContext context) {
    return switch ((_veri, _hata)) {
      (_, final String hata) => Center(child: Text(hata)),
      (final veri?, null) => widget.builder(context, veri),
      (null, null) => const Center(child: CircularProgressIndicator()),
    };
  }
}
// #endregion veri_yukleyici
