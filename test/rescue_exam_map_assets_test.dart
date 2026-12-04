import 'package:flutter_test/flutter_test.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/rescue_exam_map_assets.dart';

void main() {
  test('bundles diagram and map references used by the 1397 questions', () {
    expect(rescueExamMapImageData.keys, containsAll([
      'question_270', 'question_271', 'question_272', 'question_273',
      'network_plan', 'sheet_a', 'sheet_b', 'sheet_c', 'sheet_d',
    ]));
    expect(rescueExamMapImageData.values.every((value) => value.isNotEmpty), isTrue);
  });
}
