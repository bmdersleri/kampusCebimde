import 'package:material_ui/material_ui.dart';

import '../veri/kaynak_hatasi.dart';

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

// #region veri_yukleyici
class _VeriYukleyiciState<T> extends State<VeriYukleyici<T>> {
  late Future<T> _istek;

  @override
  void initState() {
    super.initState();
    _istek = widget.yukle();
  }

  void _yenidenDene() {
    setState(() {
      _istek = widget.yukle();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _istek,
      builder: (context, durum) {
        if (durum.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        final hata = durum.error;
        if (hata != null) {
          final ileti = hata is KaynakHatasi ? hata.ileti : widget.hataMetni;
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(ileti, textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _yenidenDene,
                    child: const Text('Yeniden dene'),
                  ),
                ],
              ),
            ),
          );
        }
        return widget.builder(context, durum.data as T);
      },
    );
  }
}
// #endregion veri_yukleyici
