import 'package:flutter/material.dart';
import '../../core/localization/l10n.dart';
import '../../core/services/settings.dart';
import '../../shared/widgets/widgets.dart';

class SettingsPage extends StatelessWidget {
  final Settings s;
  const SettingsPage(this.s, {super.key});

  void info(BuildContext c, L title, L body) => showDialog(
      context: c,
      builder: (d) => AlertDialog(title: Text(title.of(d)), content: SingleChildScrollView(child: Text(body.of(d))), actions: [TextButton(onPressed: () => Navigator.pop(d), child: Text(const L('OK', 'حسناً').of(d)))]));

  @override
  Widget build(BuildContext c) => ListenableBuilder(
        listenable: s,
        builder: (_, __) => Scaffold(
          appBar: AppBar(title: Text(const L('Settings', 'الإعدادات').of(c))),
          body: ListView(padding: const EdgeInsets.all(16), children: [
            Text(const L('Language', 'اللغة').of(c), style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            SegmentedButton<String>(
              segments: const [ButtonSegment(value: 'ar', label: Text('العربية')), ButtonSegment(value: 'en', label: Text('English'))],
              selected: {s.locale.languageCode},
              onSelectionChanged: (v) => s.setLang(v.first),
            ),
            const SizedBox(height: 20),
            Text(const L('Theme', 'المظهر').of(c), style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            SegmentedButton<ThemeMode>(
              segments: [
                ButtonSegment(value: ThemeMode.system, label: Text(const L('System', 'النظام').of(c))),
                ButtonSegment(value: ThemeMode.light, label: Text(const L('Light', 'فاتح').of(c))),
                ButtonSegment(value: ThemeMode.dark, label: Text(const L('Dark', 'داكن').of(c))),
              ],
              selected: {s.mode},
              onSelectionChanged: (v) => s.setMode(v.first),
            ),
            const Divider(height: 32),
            ListTile(leading: const Icon(Icons.info_outline), title: Text(const L('About ENQEZNY', 'عن إنقذني').of(c)), onTap: () => info(c, const L('About ENQEZNY', 'عن إنقذني'), const L('ENQEZNY (Save Me) is a first-aid education app by Group GP9. When someone needs help, make the next step easier.', 'إنقذني تطبيق للتوعية بالإسعافات الأولية من إعداد المجموعة GP9. لما حد يحتاج مساعدة، خلّي الخطوة الجاية أسهل.'))),
            ListTile(leading: const Icon(Icons.privacy_tip_outlined), title: Text(const L('Privacy policy', 'سياسة الخصوصية').of(c)), onTap: () => info(c, const L('Privacy policy', 'سياسة الخصوصية'), const L('Language, theme and trusted contacts are stored only on your device. Your location is used only when you open Nearby Help, and its coordinates are sent to OpenStreetMap services (Overpass) to find nearby places. We do not collect personal data on our own servers.', 'اللغة والمظهر وجهات الاتصال تُحفظ على جهازك فقط. الموقع يُستخدم فقط عند فتح "أقرب مساعدة" وتُرسل إحداثياته لخدمات OpenStreetMap (Overpass) للبحث عن الأماكن القريبة. لا نجمع بيانات شخصية على خوادم خاصة بنا.'))),
            ListTile(leading: const Icon(Icons.medical_information_outlined), title: Text(const L('Medical disclaimer', 'إخلاء المسؤولية الطبية').of(c)), onTap: () => info(c, const L('Medical disclaimer', 'إخلاء المسؤولية الطبية'), const L('ENQEZNY provides first-aid education only. It is not a diagnosis and does not replace doctors, paramedics or emergency services. In a life-threatening emergency, call for help first and never delay contacting emergency services.', 'إنقذني يقدم توعية بالإسعافات الأولية فقط، وليس تشخيصاً ولا يغني عن الأطباء أو المسعفين أو خدمات الطوارئ. في الحالات المهددة للحياة اتصل بالإسعاف أولاً ولا تؤخر الاتصال.'))),
            ListTile(leading: const Icon(Icons.tag), title: Text(const L('App version', 'إصدار التطبيق').of(c)), subtitle: const Text('1.0.0')),
            const SizedBox(height: 8),
            const Disclaimer(),
          ]),
        ),
      );
}
