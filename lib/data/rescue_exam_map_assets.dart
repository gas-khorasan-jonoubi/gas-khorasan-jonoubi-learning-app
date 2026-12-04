import 'dart:convert';
import 'dart:io';

import 'rescue_exam_payload_parts.dart';

/// Compressed, offline diagram and map references from the 1397 source PDF.
final Map<String, String> rescueExamMapImageData = (() {
  final bytes = ZLibDecoder().convert(base64Decode(rescueExamMapsZlibBase64));
  final decoded = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
  return decoded.map((key, value) => MapEntry(key, value as String));
})();
