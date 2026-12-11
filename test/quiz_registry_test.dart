import 'package:flutter_test/flutter_test.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/quiz_registry.dart';

void main() {
  group('بانک تدریجی نمونه سوالات آزمون کتبی امدادگران', () {
    test('contains the first verified 1396 source question', () {
      expect(rescueQuizPacks, hasLength(1));
      final pack = rescueQuizPacks.single;
      expect(pack.id, 'rescue-1396-progress');
      expect(pack.title, 'نمونه سوالات آزمون کتبی امدادگران');
      expect(pack.questions, hasLength(37));
      final question = pack.questions.first;
      expect(question['sourceNo'], 1);
      expect(question['sourceYear'], 1396);
      expect(question['q'], 'کدام یک از موارد ذیل جزء خط‌مشی شرکت گاز است؟');
      expect(question['a'], [
        'رعایت الزامات قانونی و استانداردهای ملی و بین‌المللی',
        'احترام به کارکنان و ارتقاء سطح انگیزه',
        'حفظ و مراقبت از محیط زیست و جلوگیری از آلودگی',
        'همه موارد',
      ]);
      expect(question['correct'], 3);
    });


    test('all 58 questions map to the red answer key in the first six pages of 1396', () {
      final questions = quizPacks
          .expand((pack) => pack.questions)
          .where((question) => question.containsKey('sourceNo'))
          .toList()
        ..sort((a, b) => (a['sourceNo'] as int).compareTo(b['sourceNo'] as int));
      const redAnswerIndexes = [
        3, 0, 0, 3, 2, 3, 3, 0, 2, 1, 1, 3, 1, 0, 1, 0, 3,
        0, 3, 3, 1, 2, 2, 2, 2, 2, 0, 1, 3, 1, 3, 2, 0, 1, 3, 0, 3,
        0, 3, 0, 2, 1, 0, 3, 1,
        2, 2, 2, 0, 0, 3, 1, 1, 1, 2, 3, 2, 2,
      ];
      expect(questions, hasLength(58));
      expect(questions.map((q) => q['sourceNo']).toList(),
          List<int>.generate(58, (i) => i + 1));
      expect(questions.every((q) => q['sourceYear'] == 1396), isTrue);
      expect(questions.map((q) => q['correct']).toList(), redAnswerIndexes);
    });

    test('keeps all 20 existing legacy quizzes registered', () {
      expect(quizPacks, hasLength(23));
      expect(quizPacks.skip(3), hasLength(20));
      expect(quizPacks.skip(3).map((pack) => pack.id).toSet(), hasLength(20));
      expect(quizPacks.skip(3).every((pack) => !pack.id.startsWith('rescue-')), isTrue);
    });
  });
}
