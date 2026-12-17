import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Flutter SDK kökünü bulur: önce FLUTTER_ROOT, yoksa çalıştırılabilir dosyadan
/// yukarı çıkarak `bin/cache/artifacts/material_fonts` içeren dizini arar.
Directory _sdkKokunuBul() {
  bool gecerli(Directory d) =>
      Directory('${d.path}/bin/cache/artifacts/material_fonts').existsSync();

  final env = Platform.environment['FLUTTER_ROOT'];
  if (env != null && env.isNotEmpty) {
    final d = Directory(env);
    if (gecerli(d)) return d;
  }
  var d = File(Platform.resolvedExecutable).parent;
  while (true) {
    if (gecerli(d)) return d;
    final ust = d.parent;
    if (ust.path == d.path) break;
    d = ust;
  }
  throw StateError(
    'Flutter SDK kökü bulunamadı (FLUTTER_ROOT=$env, '
    'çalıştırılabilir=${Platform.resolvedExecutable}).',
  );
}

/// SDK içindeki Roboto-*.ttf dosyalarını 'Roboto' ailesi olarak yükler.
/// Bulunamazsa sessizce Ahem'e düşmez; StateError fırlatır.
Future<void> yaziTipleriniYukle() async {
  final kok = _sdkKokunuBul();
  final dizin = Directory('${kok.path}/bin/cache/artifacts/material_fonts');
  final dosyalar = dizin.listSync().whereType<File>().where((f) {
    final ad = f.uri.pathSegments.last.toLowerCase();
    return ad.startsWith('roboto-') && ad.endsWith('.ttf');
  }).toList()..sort((a, b) => a.path.compareTo(b.path));
  if (dosyalar.isEmpty) {
    throw StateError('Roboto-*.ttf dosyası bulunamadı: ${dizin.path}');
  }
  final yukleyici = FontLoader('Roboto');
  for (final f in dosyalar) {
    final baytlar = await f.readAsBytes();
    yukleyici.addFont(Future.value(ByteData.sublistView(baytlar)));
  }
  await yukleyici.load();

  final simgeler = File('${dizin.path}/materialicons-regular.otf');
  if (!simgeler.existsSync()) {
    throw StateError('MaterialIcons yazı tipi bulunamadı: ${simgeler.path}');
  }
  final simgeYukleyici = FontLoader('MaterialIcons')
    ..addFont(simgeler.readAsBytes().then((b) => ByteData.sublistView(b)));
  await simgeYukleyici.load();
}

/// Golden testlerinin ortak telefon ekranı: 1080×2400 fiziksel piksel,
/// piksel oranı 3,0 (mantıksal boyut 360×800). Gölgeler gerçek hâliyle
/// çizilir (flutter_test varsayılan olarak onları düz siyah bloğa çevirir)
/// ve köşedeki DEBUG şeridi gizlenir. Test bitince hepsi geri alınır.
// #region telefon_ekrani
void telefonEkraniAyarla(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3.0;
  debugDisableShadows = false;
  WidgetsApp.debugAllowBannerOverride = false;
  addTearDown(() {
    debugDisableShadows = true;
    WidgetsApp.debugAllowBannerOverride = true;
    tester.view.reset();
  });
}
// #endregion telefon_ekrani

/// Golden testlerinin ortak tablet ekranı: 2560×1600 fiziksel piksel,
/// piksel oranı 2,0 (mantıksal boyut 1280×800). Gölgeler gerçek hâliyle
/// çizilir (flutter_test varsayılan olarak onları düz siyah bloğa çevirir)
/// ve köşedeki DEBUG şeridi gizlenir. Test bitince hepsi geri alınır.
void tabletEkraniAyarla(WidgetTester tester) {
  tester.view.physicalSize = const Size(2560, 1600);
  tester.view.devicePixelRatio = 2.0;
  debugDisableShadows = false;
  WidgetsApp.debugAllowBannerOverride = false;
  addTearDown(() {
    debugDisableShadows = true;
    WidgetsApp.debugAllowBannerOverride = true;
    tester.view.reset();
  });
}
