import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gas_khorasan_jonoubi_learning_app/main.dart';

void main() {
  testWidgets('opens the first rescue exam as a 40-question, 20-minute exam', (tester) async {
    await tester.view.setPhysicalSize(const Size(400, 900));
    await tester.view.setDevicePixelRatio(1);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: ExamPage())),
    );
    final title = find.text('نمونه سوالات آزمون کتبی امدادگران').first;
    await tester.ensureVisible(title);
    final tile = find.ancestor(of: title, matching: find.byType(ListTile));
    await tester.tap(tile);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(find.text('نمونه سوالات آزمون کتبی امدادگران - 1 از 40'), findsOneWidget);
    expect(find.text('20:00'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
