import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/rescue_exam_data_part_00.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/rescue_exam_data_part_01.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/rescue_exam_data_part_02.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/rescue_exam_data_part_03.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/rescue_exam_data_part_04.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/rescue_exam_data_part_05.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/rescue_exam_data_part_06.dart';
import 'package:gas_khorasan_jonoubi_learning_app/data/rescue_exam_data_part_07.dart';

void main() {
  test('diagnose compressed rescue payload chunk boundary', () {
    final parts = <String>[
      rescueExamDataPart00,
      rescueExamDataPart01,
      rescueExamDataPart02,
      rescueExamDataPart03,
      rescueExamDataPart04,
      rescueExamDataPart05,
      rescueExamDataPart06,
      rescueExamDataPart07,
    ];
    final output = <int>[];
    final decoder = ZLibDecoder().startChunkedConversion(
      ChunkedConversionSink<List<int>>.withCallback((chunks) {
        for (final chunk in chunks) {
          output.addAll(chunk);
        }
      }),
    );
    var failedAt = -1;
    for (var i = 0; i < parts.length; i++) {
      try {
        decoder.add(base64Decode(parts[i]));
      } catch (error) {
        failedAt = i;
        // ignore: avoid_print
        print('RESCUE_PAYLOAD_FAILED_AT_PART=${i.toString().padLeft(2, '0')} ERROR=$error');
        break;
      }
    }
    if (failedAt == -1) {
      try {
        decoder.close();
      } catch (error) {
        // ignore: avoid_print
        print('RESCUE_PAYLOAD_FAILED_AT_CLOSE ERROR=$error');
        failedAt = parts.length;
      }
    }
    // ignore: avoid_print
    print('RESCUE_PAYLOAD_DECODED_BYTES=${output.length}');
    expect(failedAt, -1, reason: 'Compressed payload must decode without corruption');
  });
}
