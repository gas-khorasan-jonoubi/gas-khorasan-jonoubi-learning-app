import 'package:flutter_test/flutter_test.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/quiz_registry.dart';

void main() {
  group('نمونه سوالات آزمون کتبی امدادگران', () {
    test('replaces the previous quiz catalogue with 15 forty-question exams', () {
      expect(quizPacks, hasLength(15));
      expect(quizPacks.map((pack) => pack.id).toSet().length, 15);
      expect(
        quizPacks.every((pack) => pack.title == 'نمونه سوالات آزمون کتبی امدادگران'),
        isTrue,
      );
      expect(quizPacks.take(7).every((pack) => pack.id.startsWith('rescue-1396-')), isTrue);
      expect(quizPacks.skip(7).every((pack) => pack.id.startsWith('rescue-1397-')), isTrue);
      for (final pack in quizPacks) {
        expect(pack.questionCount, 40, reason: pack.id);
        expect(pack.durationSeconds, 1200, reason: pack.id);
      }
    });

    test('contains every source question from both PDFs and preserves answer keys', () {
      final sourceQuestionIds = <String>{};
      for (final pack in quizPacks) {
        final year = pack.id.split('-')[1];
        for (final question in pack.questions) {
          expect(question['q'], isA<String>());
          expect((question['q'] as String).trim(), isNotEmpty);
          expect(question['a'], ['الف', 'ب', 'ج', 'د']);
          // Source alternatives must remain visible in the question text; the
          // radio controls record the corresponding Persian option letter.
          expect((question['q'] as String).length, greaterThan(40), reason: pack.id);
          expect(question['correct'], inInclusiveRange(0, 3));
          final sourceNo = question['sourceNo'] as int;
          sourceQuestionIds.add('$year-$sourceNo');
        }
      }
      expect(sourceQuestionIds, hasLength(588));
      for (var n = 1; n <= 275; n++) {
        expect(sourceQuestionIds, contains('1396-$n'));
      }
      for (var n = 1; n <= 313; n++) {
        expect(sourceQuestionIds, contains('1397-$n'));
      }
    });
  });
}
