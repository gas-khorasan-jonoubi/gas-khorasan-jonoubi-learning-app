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
  test('diagnose compressed rescue payload corruption offset', () {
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

    var failedPart = -1;
    var failedByteOffset = -1;
    for (var i = 0; i < parts.length; i++) {
      final bytes = base64Decode(parts[i]);
      const chunkSize = 64;
      for (var offset = 0; offset < bytes.length; offset += chunkSize) {
        final end = (offset + chunkSize < bytes.length) ? offset + chunkSize : bytes.length;
        try {
          decoder.add(bytes.sublist(offset, end));
        } catch (error) {
          failedPart = i;
          failedByteOffset = offset;
          // ignore: avoid_print
          print('RESCUE_PAYLOAD_FAILED_PART=${i.toString().padLeft(2, '0')} BYTE_OFFSET=$offset ERROR=$error');
          break;
        }
      }
      if (failedPart != -1) break;
    }

    if (failedPart == -1) {
      try {
        decoder.close();
      } catch (error) {
        failedPart = parts.length;
        // ignore: avoid_print
        print('RESCUE_PAYLOAD_FAILED_AT_CLOSE ERROR=$error');
      }
    }
    // ignore: avoid_print
    print('RESCUE_PAYLOAD_DECODED_BYTES=${output.length}');
    expect(failedPart, -1, reason: 'Compressed payload must decode without corruption');
    expect(failedByteOffset, -1);
  });
}
