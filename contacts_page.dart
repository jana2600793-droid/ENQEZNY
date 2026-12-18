import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/localization/l10n.dart';
import '../../core/theme/theme.dart';
import '../../shared/widgets/widgets.dart';

class ContactsPage extends StatefulWidget {
  const ContactsPage({super.key});
  @override
  State<ContactsPage> createState() => _ContactsState();
}

class _ContactsState extends State<ContactsPage> {
  List<Map<String, String>> saved = [];
  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      final l = p.getStringList('contacts') ?? [];
      if (mounted) setState(() => saved = l.map((e) => Map<String, String>.from(jsonDecode(e))).toList());
    });
  }

  Future<void> _save() async => (await SharedPreferences.getInstance()).setStringList('contacts', saved.map(jsonEncode).toList());

  Future<void> _add() async {
    final n = TextEditingController(), p = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(const L('Add trusted contact', 'إضافة جهة اتصال موثوقة').of(d)),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: n, decoration: InputDecoration(labelText: const L('Name', 'الاسم').of(d))),
          TextField(controller: p, keyboardType: TextInputType.phone, decoration: InputDecoration(labelText: const L('Phone number', 'رقم الهاتف').of(d))),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d, false), child: Text(const L('Cancel', 'إلغاء').of(d))),
          FilledButton(onPressed: () => Navigator.pop(d, true), child: Text(const L('Save', 'حفظ').of(d))),
        ],
      ),
    );
    if (ok == true && n.text.trim().isNotEmpty && p.text.trim().isNotEmpty) {
      setState(() => saved.add({'name': n.text.trim(), 'phone': p.text.trim()}));
      await _save();
    }
  }

  @override
  Widget build(BuildContext c) => Scaffold(
        appBar: AppBar(title: Text(const L('Emergency Contacts', 'أرقام الطوارئ').of(c))),
        floatingActionButton: FloatingActionButton.extended(onPressed: _add, icon: const Icon(Icons.person_add), label: Text(const L('Add contact', 'إضافة جهة').of(c))),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          ListTile(
            tileColor: red.withOpacity(.1),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            leading: const Icon(Icons.local_hospital, color: red),
            title: Text(const L('Ambulance (Egypt)', 'الإسعاف (مصر)').of(c)),
            subtitle: const Text('123'),
            trailing: IconButton(icon: const Icon(Icons.call, color: red), onPressed: () => openUrl(c, 'tel:123')),
          ),
          const SizedBox(height: 16),
          Text(const L('My trusted contacts', 'جهات الاتصال الموثوقة').of(c), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          if (saved.isEmpty) Padding(padding: const EdgeInsets.all(12), child: Text(const L('No contacts saved yet.', 'لا توجد جهات محفوظة.').of(c))),
          for (var i = 0; i < saved.length; i++)
            ListTile(
              leading: const Icon(Icons.person, color: teal),
              title: Text(saved[i]['name']!),
              subtitle: Text(saved[i]['phone']!),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(icon: const Icon(Icons.call, color: teal), onPressed: () => openUrl(c, 'tel:${saved[i]['phone']}')),
                IconButton(icon: const Icon(Icons.delete_outline), onPressed: () async { setState(() => saved.removeAt(i)); await _save(); }),
              ]),
            ),
          const SizedBox(height: 70),
        ]),
      );
}
