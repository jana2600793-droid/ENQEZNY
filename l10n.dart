import 'package:flutter/widgets.dart';

/// Bilingual string. Usage: const L('Hello','مرحبا').of(context)
class L {
  final String en, ar;
  const L(this.en, this.ar);
  String of(BuildContext c) => Localizations.localeOf(c).languageCode == 'ar' ? ar : en;
}
