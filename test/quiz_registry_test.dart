import 'package:flutter_test/flutter_test.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/quiz_registry.dart';

void main() {
  group('نمونه سوالات آزمون کتبی امدادگران', () {
    test('contains 15 packs covering all 588 source questions without padding', () {
      expect(quizPacks, hasLength(15));
      expect(quizPacks.map((pack) => pack.id).toSet().length, 15);
      expect(
        quizPacks.every((pack) => pack.title == 'نمونه سوالات آزمون کتبی امدادگران'),
        isTrue,
      );
      expect(quizPacks.take(7).every((pack) => pack.id.startsWith('rescue-1396-')), isTrue);
      expect(quizPacks.skip(7).every((pack) => pack.id.startsWith('rescue-1397-')), isTrue);

      // 1396 contains 275 questions: six full packs and one pack of 35.
      expect(quizPacks.take(6).every((pack) => pack.questionCount == 40), isTrue);
      expect(quizPacks[6].questionCount, 35);
      // 1397 contains 313 questions: seven full packs and one pack of 33.
      expect(quizPacks.skip(7).take(7).every((pack) => pack.questionCount == 40), isTrue);
      expect(quizPacks.last.questionCount, 33);
      expect(quizPacks.every((pack) => pack.durationSeconds == 1200), isTrue);
    });

    test('contains every source question from both PDFs exactly once and preserves answer keys', () {
      final sourceQuestionIds = <String>[];
      for (final pack in quizPacks) {
        final year = pack.id.split('-')[1];
        for (final question in pack.questions) {
          expect(question['q'], isA<String>());
          expect((question['q'] as String).trim(), isNotEmpty);
          expect(question['a'], ['الف', 'ب', 'ج', 'د']);
          // Source alternatives remain visible in the question text; the
          // radio controls record the corresponding Persian option letter.
          expect((question['q'] as String).length, greaterThan(40), reason: pack.id);
          expect(question['correct'], inInclusiveRange(0, 3));
          final sourceNo = question['sourceNo'] as int;
          sourceQuestionIds.add('$year-$sourceNo');
        }
      }

      expect(sourceQuestionIds, hasLength(588));
      expect(sourceQuestionIds.toSet(), hasLength(588));
      for (var n = 1; n <= 275; n++) {
        expect(sourceQuestionIds, contains('1396-$n'));
      }
      for (var n = 1; n <= 313; n++) {
        expect(sourceQuestionIds, contains('1397-$n'));
      }
    });
  });
}
