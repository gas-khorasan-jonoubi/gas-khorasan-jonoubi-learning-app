import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gas_khorasan_jonoubi_learning_app/main.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/quiz_models.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/quiz_registry.dart';

Widget _examHost() => const MaterialApp(home: Scaffold(body: ExamPage()));

Future<void> _openFirstExam(WidgetTester tester) async {
  await tester.pumpWidget(_examHost());
  final title = find.text('نمونه سوالات آزمون کتبی امدادگران').first;
  await tester.ensureVisible(title);
  final tile = find.ancestor(of: title, matching: find.byType(ListTile));
  expect(tile, findsOneWidget);
  await tester.tap(tile);
  await tester.pump(const Duration(milliseconds: 400));
  await tester.pump();
  expect(find.textContaining('1 از 1'), findsOneWidget);
  expect(find.text('00:30'), findsOneWidget);
}

void main() {
  testWidgets('opens the first imported 40-question rescue exam', (tester) async {
    await _openFirstExam(tester);
    expect(find.text('کدام یک از موارد ذیل جزء خط‌مشی شرکت گاز است؟'), findsOneWidget);
    final options = rescueQuizPacks.single.questions.single['a'] as List<String>;
    for (final option in options) { expect(find.text(option), findsOneWidget); }
    expect(tester.takeException(), isNull);
  });

  testWidgets('records a selected answer and saves the exam result', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await _openFirstExam(tester);

    final firstOptions = quizPacks.first.questions.first['a'] as List<String>;
    expect(firstOptions, hasLength(4));
    await tester.tap(find.text(firstOptions.first).last);
    await tester.pump();
    expect(find.text('پاسخ این سؤال ثبت شده است'), findsOneWidget);

    // ListView builds off-screen children lazily. Scroll before looking up
    // the finish control so the test verifies the real visible user flow.
    await tester.drag(find.byType(ListView).last, const Offset(0, -600));
    await tester.pumpAndSettle();

    final finish = find.text('پایان آزمون و ثبت نتیجه');
    expect(finish, findsOneWidget);
    await tester.ensureVisible(finish);
    await tester.tap(finish);
    await tester.pumpAndSettle();

    expect(find.text('جزئیات نتیجه آزمون'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('exam_results');
    expect(saved, isNotNull);
    expect(saved, hasLength(1));
    final record = jsonDecode(saved!.single) as Map<String, dynamic>;
    expect(record['examId'], quizPacks.first.id);
    expect(record['examTitle'], 'نمونه سوالات آزمون کتبی امدادگران');
    expect(record['unanswered'], 0);
  });

  testWidgets('automatically finishes when the total timer reaches zero', (tester) async {
    SharedPreferences.setMockInitialValues({});
    const pack = QuizPack(
      id: 'timer-test',
      title: 'آزمون آزمایشی زمان',
      description: 'آزمون کوتاه برای کنترل پایان خودکار',
      questions: [
        {'q': 'پرسش زمان‌سنج چیست؟', 'a': ['الف', 'ب', 'ج', 'د'], 'correct': 0},
      ],
    );
    var testNow = DateTime.utc(2026, 1, 1);
    await tester.pumpWidget(MaterialApp(home: QuizPage(pack: pack, clock: () => testNow)));
    expect(find.text('00:30'), findsOneWidget);
    testNow = testNow.add(const Duration(seconds: 29));
    await tester.pump(const Duration(seconds: 29));
    expect(find.text('00:01'), findsOneWidget);
    testNow = testNow.add(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    await tester.pumpAndSettle();
    expect(find.text('جزئیات نتیجه آزمون'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('exam_results');
    expect(saved, hasLength(1));
    final record = jsonDecode(saved!.single) as Map<String, dynamic>;
    expect(record['examId'], 'timer-test');
    expect(record['unanswered'], 1);
  });

  testWidgets('quiz title and timer fit on a compact phone screen', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(MaterialApp(home: QuizPage(pack: quizPacks.first)));
    await tester.pump();
    expect(find.text('00:30'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
