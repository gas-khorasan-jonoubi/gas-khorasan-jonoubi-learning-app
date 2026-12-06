import 'package:flutter_test/flutter_test.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/quiz_registry.dart';

void main() {
  group('نمونه سوالات آزمون کتبی امدادگران', () {
    test('keeps 15 rescue packs and all 20 legacy packs registered', () {
      expect(rescueQuizPacks, hasLength(15));
      expect(quizPacks, hasLength(35));
      expect(quizPacks.take(15).map((pack) => pack.id), rescueQuizPacks.map((pack) => pack.id));
      expect(quizPacks.skip(15).map((pack) => pack.id).toSet(), hasLength(20));
      expect(quizPacks.skip(15).every((pack) => !pack.id.startsWith('rescue-')), isTrue);
      expect(quizPacks.map((pack) => pack.id).toSet(), hasLength(35));
    });

    test('rescue packs cover the expected source question counts', () {
      expect(rescueQuizPacks.take(7).every((pack) => pack.id.startsWith('rescue-1396-')), isTrue);
      expect(rescueQuizPacks.skip(7).every((pack) => pack.id.startsWith('rescue-1397-')), isTrue);
      expect(rescueQuizPacks.take(6).every((pack) => pack.questionCount == 40), isTrue);
      expect(rescueQuizPacks[6].questionCount, 35);
      expect(rescueQuizPacks.skip(7).take(7).every((pack) => pack.questionCount == 40), isTrue);
      expect(rescueQuizPacks.last.questionCount, 33);
      for (final pack in rescueQuizPacks) {
        expect(pack.durationSeconds, pack.questionCount * 30);
      }
    });

    test('contains every rescue source question exactly once with valid answer indexes', () {
      final sourceQuestionIds = <String>[];
      for (final pack in rescueQuizPacks) {
        final year = pack.id.split('-')[1];
        for (final question in pack.questions) {
          expect(question['q'], isA<String>());
          expect((question['q'] as String).trim(), isNotEmpty);
          final options = question['a'];
          expect(options, isA<List<dynamic>>(), reason: pack.id);
          expect((options as List<dynamic>), hasLength(4), reason: pack.id);
          expect(
            options.every((option) => option is String && option.trim().isNotEmpty),
            isTrue,
            reason: 'هر سؤال باید چهار متن گزینهٔ واقعی و غیرخالی داشته باشد: ${pack.id}',
          );
          expect(
            options.toSet(), hasLength(4),
            reason: 'گزینه‌های تکراری پذیرفته نیستند: ${pack.id}',
          );
          expect(
            options.toSet().intersection({'الف', 'ب', 'ج', 'د'}), isEmpty,
            reason: 'برچسب گزینه نمی‌تواند جای متن گزینه باشد: ${pack.id}',
          );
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

    test('legacy quiz packs remain available after rescue packs', () {
      expect(quizPacks.skip(15).map((pack) => pack.title), contains('آزمون مبانی ایمنی و HSE'));
      expect(quizPacks.skip(15).map((pack) => pack.title), contains('آزمون مدیریت تغییر و استقرار روش‌های جدید'));
    });
  });
}
