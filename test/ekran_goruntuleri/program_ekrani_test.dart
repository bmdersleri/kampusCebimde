@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/ekranlar/program_ekrani.dart';
import 'package:kampus_cebimde/model/model.dart';
import 'package:kampus_cebimde/tema.dart';
import 'package:kampus_cebimde/veri/ornek_veri.dart';
import 'package:material_ui/material_ui.dart';

import 'golden_yardimcisi.dart';

Widget _uygulama() {
  return MaterialApp(
    theme: uygulamaTemasi,
    home: ProgramEkrani(dersler: ornekDersler.donemin(Donem.guz)),
  );
}

void main() {
  setUpAll(yaziTipleriniYukle);

  testWidgets('program: telefon', (tester) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(_uygulama());

    await expectLater(
      find.byType(ProgramEkrani),
      matchesGoldenFile('goldens/ekran_program_telefon.png'),
    );
  });

  testWidgets('program: tablet', (tester) async {
    tabletEkraniAyarla(tester);
    await tester.pumpWidget(_uygulama());

    await expectLater(
      find.byType(ProgramEkrani),
      matchesGoldenFile('goldens/ekran_program_tablet.png'),
    );
  });
}
