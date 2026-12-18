import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Settings extends ChangeNotifier {
  Locale locale = const Locale('ar');
  ThemeMode mode = ThemeMode.system;
  SharedPreferences? _p;

  Future<void> load() async {
    _p = await SharedPreferences.getInstance();
    locale = Locale(_p!.getString('lang') ?? 'ar');
    mode = ThemeMode.values[_p!.getInt('theme') ?? 0];
  }

  void setLang(String l) {
    locale = Locale(l);
    _p?.setString('lang', l);
    notifyListeners();
  }

  void setMode(ThemeMode m) {
    mode = m;
    _p?.setInt('theme', m.index);
    notifyListeners();
  }
}
