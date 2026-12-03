import 'package:flutter/material.dart';

import 'game/word_bank.dart';
import 'ui/mat_tu_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadVietnameseWords();
  runApp(const MatTuApp());
}
