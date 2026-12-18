import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:enqezny/app.dart';
import 'package:enqezny/core/services/settings.dart';

void main() {
  testWidgets('home shows, language and theme switch', (t) async {
    SharedPreferences.setMockInitialValues({'lang': 'en'});
    final s = Settings();
    await s.load();
    await t.pumpWidget(App(s));
    await t.pumpAndSettle(const Duration(seconds: 3));
    expect(find.text('Call ambulance 123'), findsOneWidget);
    s.setLang('ar');
    await t.pumpAndSettle();
    expect(find.text('اتصل بالإسعاف 123'), findsOneWidget);
    s.setMode(ThemeMode.dark);
    await t.pumpAndSettle();
    expect(s.mode, ThemeMode.dark);
  });
}
