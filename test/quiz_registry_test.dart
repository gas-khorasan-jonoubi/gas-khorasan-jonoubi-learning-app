import 'package:flutter_test/flutter_test.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/quiz_registry.dart';

void main() {
  group('دسته‌بندی آزمون‌های سال ۱۳۹۶', () {
    test('contains questions 1 through 45 in the independent general skills quiz', () {
      expect(rescueQuizPacks, hasLength(8));
      final pack = rescueQuizPacks.first;
      expect(pack.id, 'general-skills-1396');
      expect(pack.title, 'مهارت های عمومی');
      expect(pack.questions, hasLength(45));
      expect(pack.questions.first['sourceNo'], 1);
      expect(pack.questions.last['sourceNo'], 45);
      expect(pack.questions.every((q) => q['sourceYear'] == 1396), isTrue);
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


    test('all 275 questions map to the red answer key in the 1396 source', () {
      final questions = rescueQuizPacks
          .expand((pack) => pack.questions)
          .where((question) => question.containsKey('sourceNo'))
          .toList()
        ..sort((a, b) => (a['sourceNo'] as int).compareTo(b['sourceNo'] as int));
      final redAnswerIndexes = <int>[
        3, 0, 0, 3, 2, 3, 3, 0, 2, 1, 1, 3, 1, 0, 1,
        0, 3, 0, 3, 3, 1, 2, 2, 2, 2, 2, 0, 1, 3, 1,
        3, 2, 0, 1, 3, 0, 3, 0, 3, 0, 2, 1, 0, 3, 1,
        2, 2, 2, 0, 0, 3, 1, 1, 1, 2, 3, 2, 2, 2, 3,
        3, 1, 1, 1, 1, 2, 0, 3, 1, 2, 2, 3, 2, 2, 2,
        1, 1, 0, 3, 3, 2, 3, 2, 2, 3, 3, 1, 1, 0, 1,
        2, 0, 3, 3, 1, 3, 1, 1, 0, 3, 3, 2, 3, 1, 2,
        3, 3, 2, 3, 2, 0, 0, 0, 2, 0, 2, 0, 1, 0, 1,
        3, 0, 3, 0, 2, 0, 1, 0, 3, 2, 3, 2, 1, 3, 3,
        0, 2, 1, 1, 3, 1, 2, 2, 1, 0, 2, 3, 2, 2, 1,
        0, 0, 1, 3, 0, 2, 1, 1, 3, 0, 0, 3, 1, 0, 2,
        0, 0, 1, 3, 0, 2, 3, 0, 0, 3, 3, 2, 2, 2, 0,
        0, 0, 0, 1, 3, 3, 2, 1, 0, 1, 0, 3, 2, 2, 2,
        0, 2, 2, 1, 2, 1, 2, 2, 1, 1, 0, 0, 0, 0, 1,
        3, 2, 0, 3, 2, 2, 2, 1, 1, 1, 0, 0, 3, 0, 3,
        3, 1, 2, 2, 3, 0, 1, 2, 3, 2, 3, 2, 2, 1, 3,
        1, 3, 3, 3, 2, 0, 3, 1, 3, 2, 0, 1, 1, 2, 0,
        0, 3, 1, 3, 0, 0, 2, 1, 2, 2, 3, 1, 1, 3, 1,
        3, 3, 0, 2, 2
      ];
      expect(questions, hasLength(275));
      expect(questions.map((q) => q['sourceNo']).toList(),
          List<int>.generate(275, (i) => i + 1));
      expect(questions.every((q) => q['sourceYear'] == 1396), isTrue);
      expect(questions.map((q) => q['correct']).toList(), redAnswerIndexes);
    });

    test('contains questions 46 through 109 in the independent network equipment quiz', () {
      expect(networkEquipmentQuizPack.id, 'network-equipment-1396');
      expect(networkEquipmentQuizPack.title, 'تجهیزات و اقلام شبکه و امداد');
      expect(networkEquipmentQuizPack.questions, hasLength(64));
      expect(networkEquipmentQuizPack.questions.first['sourceNo'], 46);
      expect(networkEquipmentQuizPack.questions.last['sourceNo'], 109);
      expect(networkEquipmentQuizPack.questions.every((q) => q['sourceYear'] == 1396), isTrue);
    });

    test('contains questions 110 through 135 in the independent gas clearance quiz', () {
      expect(gasClearanceQuizPack.id, 'gas-clearance-1396');
      expect(gasClearanceQuizPack.title, 'حریم ها');
      expect(gasClearanceQuizPack.questions, hasLength(26));
      expect(gasClearanceQuizPack.questions.first['sourceNo'], 110);
      expect(gasClearanceQuizPack.questions.last['sourceNo'], 135);
      expect(gasClearanceQuizPack.questions.map((q) => q['correct']).toList(),
          [2, 0, 0, 0, 2, 0, 2, 0, 1, 0, 1, 3, 0, 3, 0, 2, 0, 1, 0, 3, 2, 3, 2, 1, 3, 3]);
      expect(gasClearanceQuizPack.questions.every((q) => q['sourceYear'] == 1396), isTrue);
    });

    test('matches source answers for unit conversion questions 136 through 143', () {
      final questions = unitConversionQuizPack.questions
          .where((q) => (q['sourceNo'] as int) <= 143)
          .toList();
      expect(questions, hasLength(8));
      expect(questions.map((q) => q['correct']).toList(),
          [0, 2, 1, 1, 3, 1, 2, 2]);
      expect(questions.map((q) => q['sourceNo']).toList(),
          [136, 137, 138, 139, 140, 141, 142, 143]);
    });

    test('contains questions 136 through 157 in the independent unit conversion quiz', () {
      expect(unitConversionQuizPack.id, 'unit-conversion-1396');
      expect(unitConversionQuizPack.title, 'تبدیل واحد');
      expect(unitConversionQuizPack.questions, hasLength(22));
      expect(unitConversionQuizPack.questions.first['sourceNo'], 136);
      expect(unitConversionQuizPack.questions.last['sourceNo'], 157);
      expect(unitConversionQuizPack.questions.map((q) => q['correct']).toList(),
          [0, 2, 1, 1, 3, 1, 2, 2, 1, 0, 2, 3, 2, 2, 1, 0, 0, 1, 3, 0, 2, 1]);
      expect(unitConversionQuizPack.questions.every((q) => q['sourceYear'] == 1396), isTrue);
    });

    test('contains questions 158 through 209 in the independent safety and firefighting quiz', () {
      expect(safetyFireQuizPack.id, 'safety-fire-1396');
      expect(safetyFireQuizPack.title, 'ایمنی و آتش‌نشانی');
      expect(safetyFireQuizPack.questions, hasLength(52));
      expect(safetyFireQuizPack.questions.first['sourceNo'], 158);
      expect(safetyFireQuizPack.questions.last['sourceNo'], 209);
      expect(safetyFireQuizPack.questions.every((q) => q['sourceYear'] == 1396), isTrue);
    });

    test('contains the instrumentation and cathodic protection questions from 1396', () {
      expect(instrumentationCathodicQuizPack.id, 'instrumentation-cathodic-1396');
      expect(instrumentationCathodicQuizPack.title, 'ابزار دقیق و حفاظت کاتدیک');
      expect(instrumentationCathodicQuizPack.questions, hasLength(49));
      expect(instrumentationCathodicQuizPack.questions.map((q) => q['sourceNo']).toList(),
          List<int>.generate(49, (i) => i + 210));
      expect(instrumentationCathodicQuizPack.questions.map((q) => q['correct']).toList(),
          [1, 3, 2, 0, 3, 2, 2, 2, 1, 1, 1, 0, 0, 3, 0, 3, 3, 1, 2, 2, 3, 0, 1, 2, 3, 2, 3, 2, 2, 1, 3, 1, 3, 3, 3, 2, 0, 3, 1, 3, 2, 0, 1, 1, 2, 0, 0, 3, 1]);
      expect(instrumentationCathodicQuizPack.questions.every((q) => q['sourceYear'] == 1396), isTrue);
    });

    test('contains questions 259 through 275 in the independent map reading quiz', () {
      expect(mapReadingQuizPack.id, 'map-reading-1396');
      expect(mapReadingQuizPack.title, 'نقشه‌خوانی');
      expect(mapReadingQuizPack.questions, hasLength(17));
      expect(mapReadingQuizPack.questions.map((q) => q['sourceNo']).toList(),
          List<int>.generate(17, (i) => i + 259));
      expect(mapReadingQuizPack.questions.map((q) => q['correct']).toList(),
          [3, 0, 0, 2, 1, 2, 2, 3, 1, 1, 3, 1, 3, 3, 0, 2, 2]);
      expect(mapReadingQuizPack.questions.every((q) => q['sourceYear'] == 1396), isTrue);
      expect(mapReadingQuizPack.questions[7]['q'],
          'اندازه واقعی خطی به طول ۱۰ سانتی‌متر از روی ازبیلت شبکه شهری چقدر است؟');
      expect(mapReadingQuizPack.questions[7]['correct'], 3);
      expect(mapReadingQuizPack.questions
          .where((q) => [264, 265, 269, 270, 271, 272, 273, 274, 275]
              .contains(q['sourceNo'])).map((q) => q['sourceNo']).toList(),
          [264, 265, 269, 270, 271, 272, 273, 274, 275]);
    });


    test('contains 22 urban and rural gas rescuer questions', () {
      expect(urbanRuralRescuerQuizPack.id, 'urban-rural-rescuer');
      expect(urbanRuralRescuerQuizPack.title, 'امدادگر گاز شهری و روستایی');
      expect(urbanRuralRescuerQuizPack.questions, hasLength(22));
      expect(urbanRuralRescuerQuizPack.questions[0]['correct'], 1);
      expect(urbanRuralRescuerQuizPack.questions[1]['correct'], 0);
      expect(urbanRuralRescuerQuizPack.questions.skip(2).every((q) => q['correct'] == 0), isTrue);
      expect(rescueQuizPacks.last, same(urbanRuralRescuerQuizPack));
    });

    test('keeps all 20 existing legacy quizzes registered', () {
      expect(quizPacks, hasLength(28));
      expect(quizPacks.skip(8), hasLength(20));
      expect(quizPacks.skip(8).map((pack) => pack.id).toSet(), hasLength(20));
      expect(quizPacks.skip(8).every((pack) => !pack.id.startsWith('rescue-')), isTrue);
    });
  });
}
