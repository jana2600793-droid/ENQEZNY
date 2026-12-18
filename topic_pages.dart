import 'package:flutter/material.dart';
import '../../core/localization/l10n.dart';
import '../../core/theme/theme.dart';
import '../../data/content.dart';
import '../../shared/widgets/widgets.dart';

class TopicListPage extends StatelessWidget {
  final L title;
  final List<Topic> topics;
  const TopicListPage(this.title, this.topics, {super.key});
  @override
  Widget build(BuildContext c) => Scaffold(
        appBar: AppBar(title: Text(title.of(c))),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          for (final t in topics)
            Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Theme.of(c).dividerColor)),
              child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                leading: CircleAvatar(backgroundColor: teal.withOpacity(.15), child: Icon(t.icon, color: teal)),
                title: Text(t.title.of(c), style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(t.desc.of(c)),
                onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => TopicPage(t))),
              ),
            ),
          const SizedBox(height: 6),
          const Disclaimer(),
        ]),
      );
}

class TopicPage extends StatelessWidget {
  final Topic t;
  const TopicPage(this.t, {super.key});

  Widget sec(BuildContext c, L title, Color color, List<L> items, {bool numbered = false}) => Padding(
        padding: const EdgeInsets.only(top: 18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title.of(c), style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 6),
          for (var i = 0; i < items.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                numbered ? CircleAvatar(radius: 12, backgroundColor: color, child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontSize: 12))) : Icon(Icons.circle, size: 8, color: color),
                const SizedBox(width: 10),
                Expanded(child: Text(items[i].of(c), style: const TextStyle(fontSize: 16, height: 1.4))),
              ]),
            ),
        ]),
      );

  @override
  Widget build(BuildContext c) => Scaffold(
        appBar: AppBar(title: Text(t.title.of(c))),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          const CallButton(),
          const SizedBox(height: 10),
          Text(t.desc.of(c), style: const TextStyle(fontSize: 16)),
          sec(c, const L('Warning signs', 'علامات التحذير'), teal, t.signs),
          sec(c, const L('What to do', 'ماذا تفعل'), teal, t.steps, numbered: true),
          sec(c, const L('What NOT to do', 'ماذا لا تفعل'), red, t.dont),
          sec(c, const L('Call emergency services when', 'اتصل بالإسعاف عندما'), red, t.call),
          const SizedBox(height: 20),
          const Disclaimer(),
        ]),
      );
}
