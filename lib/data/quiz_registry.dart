import 'dart:convert';
import 'dart:io';
import 'quiz_models.dart';
import 'rescue_exam_payload_parts.dart';

const List<String> _rescueAnswerLabels = ['الف', 'ب', 'ج', 'د'];

/// The two source PDFs are bundled offline in 15 packs containing all 588
/// source questions (275 from 1396 and 313 from 1397), without duplicate padding.
/// The original question text and the red-marked answer keys are preserved.
final List<QuizPack> quizPacks = (() {
  final compressed = base64Decode(rescueExamDataZlibBase64);
  final decoded = ZLibDecoder().convert(compressed);
  final rawPacks = jsonDecode(utf8.decode(decoded)) as List<dynamic>;

  return rawPacks.map((rawPack) {
    final pack = rawPack as Map<String, dynamic>;
    final questions = (pack['questions'] as List<dynamic>).map((rawQuestion) {
      final row = rawQuestion as List<dynamic>;
      return <String, Object>{
        'q': row[0] as String,
        'a': _rescueAnswerLabels,
        'correct': row[1] as int,
        'sourceNo': row[2] as int,
      };
    }).toList(growable: false);

    return QuizPack(
      id: pack['id'] as String,
      title: pack['title'] as String,
      description: pack['description'] as String,
      questions: questions,
    );
  }).toList(growable: false);
})();
