import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../model/model.dart';
import 'not_dogrulama.dart';

class NotEkleEkrani extends StatefulWidget {
  const NotEkleEkrani({
    super.key,
    required this.dersKodu,
    this.saat = DateTime.now,
  });

  final String dersKodu;
  final DateTime Function() saat;

  @override
  State<NotEkleEkrani> createState() => _NotEkleEkraniState();
}

class _NotEkleEkraniState extends State<NotEkleEkrani> {
  // #region not_formu_durumu
  final _formAnahtari = GlobalKey<FormState>();
  final _metin = TextEditingController();
  final _odak = FocusNode();

  @override
  void dispose() {
    _metin.dispose();
    _odak.dispose();
    super.dispose();
  }
  // #endregion not_formu_durumu

  // #region not_kaydet
  void _kaydet() {
    if (!_formAnahtari.currentState!.validate()) {
      _odak.requestFocus();
      return;
    }
    final not = DersNotu(
      dersKodu: widget.dersKodu,
      metin: _metin.text.trim(),
      tarih: widget.saat(),
    );
    context.pop(not);
  }
  // #endregion not_kaydet

  // #region temizle_iletisi
  Future<void> _temizle() async {
    if (_metin.text.trim().isEmpty) return;

    final sil = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Not silinsin mi?'),
        content: const Text('Yazdığın metin silinecek.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sil'),
          ),
        ],
      ),
    );
    if (sil != true || !mounted) return;
    _formAnahtari.currentState!.reset();
  }
  // #endregion temizle_iletisi

  // #region geri_davranisi
  Future<void> _geriIstendi(bool didPop, Object? sonuc) async {
    if (didPop) return;
    if (_metin.text.trim().isEmpty) {
      context.pop();
      return;
    }

    final cik = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Not kaydedilmedi'),
        content: const Text('Yazdığın not silinecek.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Yazmaya devam et'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sil ve çık'),
          ),
        ],
      ),
    );
    if (cik == true && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: _geriIstendi,
      child: _form(context),
    );
  }
  // #endregion geri_davranisi

  // #region not_formu_build
  Widget _form(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.dersKodu} · Not ekle')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Form(
              key: _formAnahtari,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: TextFormField(
                controller: _metin,
                focusNode: _odak,
                validator: (_) => notuDogrula(_metin.text),
                maxLength: notEnUzun,
                keyboardType: TextInputType.multiline,
                minLines: 3,
                maxLines: 6,
                decoration: const InputDecoration(
                  labelText: 'Not',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: _temizle, child: const Text('Temizle')),
                const SizedBox(width: 8),
                FilledButton(onPressed: _kaydet, child: const Text('Kaydet')),
              ],
            ),
          ],
        ),
      ),
    );
  }
  // #endregion not_formu_build
}
