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

    test('keeps all 20 existing legacy quizzes registered', () {
      expect(quizPacks, hasLength(21));
      expect(quizPacks.skip(1), hasLength(20));
      expect(quizPacks.skip(1).map((pack) => pack.id).toSet(), hasLength(20));
      expect(quizPacks.skip(1).every((pack) => !pack.id.startsWith('rescue-')), isTrue);
    });
  });
}
