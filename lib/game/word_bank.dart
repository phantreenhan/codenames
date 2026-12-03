import 'dart:convert';

import 'package:flutter/services.dart';

late final List<String> vietnameseWords;

Future<void> loadVietnameseWords() async {
  final source = await rootBundle.loadString('assets/words/vi.json');
  final words = jsonDecode(source);
  if (words is! List ||
      words.length < 25 ||
      words.any((word) => word is! String || word.trim().isEmpty) ||
      words.toSet().length != words.length) {
    throw const FormatException('Danh sách từ tiếng Việt không hợp lệ.');
  }
  vietnameseWords = List<String>.unmodifiable(words);
}
