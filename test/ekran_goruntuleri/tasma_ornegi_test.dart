@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/ornekler/tasma_ornegi.dart';
import 'package:kampus_cebimde/tema.dart';
import 'package:material_ui/material_ui.dart';

import 'golden_yardimcisi.dart';

void main() {
  setUpAll(yaziTipleriniYukle);

  testWidgets('taşan ve taşmayan kart', (tester) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(
      MaterialApp(
        theme: uygulamaTemasi,
        home: Scaffold(
          appBar: AppBar(title: const Text('Taşma')),
          body: const Column(children: [TasmaliKart(), TasmasizKart()]),
        ),
      ),
    );
    expect(tester.takeException(), isNotNull);

    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/ekran_tasma.png'),
    );
  });
}
