import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/ornekler/hareket_ornegi.dart';
import 'package:material_ui/material_ui.dart';

const _uygulama = MaterialApp(home: Scaffold(body: HareketOrnegi()));

void main() {
  testWidgets('tek dokunma çift dokunma süresinin sonunda tanınır', (
    tester,
  ) async {
    await tester.pumpWidget(_uygulama);
    await tester.tap(find.text('Dokun, çift dokun ya da basılı tut'));
    await tester.pump();
    expect(find.text('Son hareket: Dokunma'), findsNothing);
    await tester.pump(kDoubleTapTimeout);
    expect(find.text('Son hareket: Dokunma'), findsOneWidget);
  });

  testWidgets('çift dokunma ve InkWell farklı sonuçlar gösterir', (
    tester,
  ) async {
    await tester.pumpWidget(_uygulama);
    final alan = find.text('Dokun, çift dokun ya da basılı tut');
    await tester.tap(alan);
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(alan);
    await tester.pump();
    expect(find.text('Son hareket: Çift dokunma'), findsOneWidget);

    await tester.tap(find.byType(InkWell));
    await tester.pumpAndSettle();
    expect(find.text('Son hareket: InkWell'), findsOneWidget);
  });

  testWidgets('uzun basma ayrı bir sonuç gösterir', (tester) async {
    await tester.pumpWidget(_uygulama);
    await tester.longPress(find.text('Dokun, çift dokun ya da basılı tut'));
    await tester.pump();
    expect(find.text('Son hareket: Uzun basma'), findsOneWidget);
  });
}
