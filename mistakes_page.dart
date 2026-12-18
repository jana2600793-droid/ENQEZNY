import 'package:flutter/material.dart';
import '../../core/localization/l10n.dart';
import '../../core/theme/theme.dart';
import '../../data/content.dart';

class MistakesPage extends StatelessWidget {
  const MistakesPage({super.key});
  @override
  Widget build(BuildContext c) => Scaffold(
        appBar: AppBar(title: Text(const L('Common Mistakes', 'أخطاء شائعة').of(c))),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          for (final m in mistakes)
            Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Theme.of(c).dividerColor)),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [const Icon(Icons.close, color: red), const SizedBox(width: 8), Expanded(child: Text(m.wrong.of(c), style: const TextStyle(fontWeight: FontWeight.bold)))]),
                  const SizedBox(height: 6),
                  Text('${const L('Why it is dangerous: ', 'ليه خطر: ').of(c)}${m.why.of(c)}'),
                  const SizedBox(height: 6),
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [const Icon(Icons.check, color: teal), const SizedBox(width: 8), Expanded(child: Text(m.right.of(c)))]),
                ]),
              ),
            ),
        ]),
      );
}
