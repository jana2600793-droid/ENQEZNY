import 'package:flutter/material.dart';
import 'core/services/settings.dart';
import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final s = Settings();
  await s.load();
  runApp(App(s));
}
