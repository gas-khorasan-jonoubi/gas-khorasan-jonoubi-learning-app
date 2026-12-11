import 'package:flutter_test/flutter_test.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/quiz_registry.dart';

void main() {
  test('independent rescue question groups contain the verified source set and new group', () {
    expect(rescueQuizPacks, hasLength(8));
    expect(
      rescueQuizPacks.take(7).fold<int>(0, (sum, pack) => sum + pack.questionCount),
      275,
    );
    expect(urbanRuralRescuerQuizPack.questions, hasLength(22));
    expect(
      rescueQuizPacks.fold<int>(0, (sum, pack) => sum + pack.questionCount),
      297,
    );

    for (final pack in rescueQuizPacks.take(7)) {
      for (var i = 0; i < pack.questions.length; i++) {
        final question = pack.questions[i];
        expect(question['sourceYear'], 1396);
        expect(question['sourceNo'], isA<int>());
        expect((question['a'] as List<String>), hasLength(4));
        expect(question['correct'], inInclusiveRange(0, 3));
      }
    }
    for (final question in urbanRuralRescuerQuizPack.questions) {
      expect((question['q'] as String).trim(), isNotEmpty);
      expect((question['a'] as List<String>), hasLength(4));
      expect(question['correct'], inInclusiveRange(0, 3));
    }
  });
}
