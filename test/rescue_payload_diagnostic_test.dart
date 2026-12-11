import 'package:flutter_test/flutter_test.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/quiz_registry.dart';

void main() {
  test('incremental rescue question bank is independent of the corrupt legacy payload', () {
    expect(rescueQuizPacks, hasLength(1));
    final pack = rescueQuizPacks.single;
    expect(pack.questions, hasLength(37));
    for (var i = 0; i < pack.questions.length; i++) {
      final question = pack.questions[i];
      expect(question['sourceYear'], 1396);
      expect(question['sourceNo'], i + 1);
      expect((question['a'] as List<String>), hasLength(4));
      expect(question['correct'], inInclusiveRange(0, 3));
    }
  });
}
