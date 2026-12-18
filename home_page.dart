import 'package:flutter/material.dart';
import '../../core/localization/l10n.dart';
import '../../core/services/settings.dart';
import '../../core/theme/theme.dart';
import '../../data/content.dart';
import '../../shared/widgets/widgets.dart';
import '../common_mistakes/mistakes_page.dart';
import '../emergency_contacts/contacts_page.dart';
import '../first_aid/topic_pages.dart';
import '../nearby_help/nearby_page.dart';
import '../settings/settings_page.dart';
import '../videos/videos_page.dart';

class HomePage extends StatelessWidget {
  final Settings s;
  const HomePage(this.s, {super.key});

  @override
  Widget build(BuildContext c) {
    const fa = L('First Aid Guide', 'دليل الإسعافات الأولية');
    const me = L('Medical Emergencies', 'الحالات الطبية الطارئة');
    final items = <(IconData, L, Widget Function())>[
      (Icons.healing, fa, () => const TopicListPage(fa, firstAid)),
      (Icons.monitor_heart, me, () => const TopicListPage(me, emergencies)),
      (Icons.play_circle, const L('Educational Videos', 'فيديوهات تعليمية'), () => const VideosPage()),
      (Icons.report_problem, const L('Common Mistakes', 'أخطاء شائعة'), () => const MistakesPage()),
      (Icons.local_hospital, const L('Nearby Help', 'أقرب مساعدة'), () => const NearbyPage()),
      (Icons.contacts, const L('Emergency Contacts', 'أرقام الطوارئ'), () => const ContactsPage()),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Row(mainAxisSize: MainAxisSize.min, children: [Logo(size: 30), SizedBox(width: 8), Text('ENQEZNY')]),
        actions: [IconButton(icon: const Icon(Icons.settings), onPressed: () => Navigator.push(c, MaterialPageRoute(builder: (_) => SettingsPage(s))))],
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text(const L('Welcome', 'أهلاً بيك').of(c), style: Theme.of(c).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        Text(const L('When someone needs help, make the next step easier.', 'لما حد يحتاج مساعدة، خلّي الخطوة الجاية أسهل.').of(c)),
        const SizedBox(height: 14),
        InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => showSearch(context: c, delegate: TopicSearch()),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(border: Border.all(color: teal), borderRadius: BorderRadius.circular(16)),
            child: Row(children: [const Icon(Icons.search, color: teal), const SizedBox(width: 10), Text(const L('Search an emergency or symptom', 'ابحث عن حالة طارئة أو عَرَض').of(c))]),
          ),
        ),
        const SizedBox(height: 14),
        const CallButton(),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.25,
          children: [
            for (final it in items)
              Card(
                elevation: 0,
                color: Theme.of(c).colorScheme.surfaceContainerHighest.withOpacity(.5),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => it.$3())),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(it.$1, size: 36, color: teal),
                      const SizedBox(height: 8),
                      Text(it.$2.of(c), textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600)),
                    ]),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),
        const Disclaimer(),
      ]),
    );
  }
}

class TopicSearch extends SearchDelegate<void> {
  @override
  String get searchFieldLabel => 'Search / بحث';
  @override
  List<Widget> buildActions(BuildContext c) => [IconButton(icon: const Icon(Icons.clear), onPressed: () => query = '')];
  @override
  Widget buildLeading(BuildContext c) => IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => close(c, null));
  @override
  Widget buildResults(BuildContext c) => _list(c);
  @override
  Widget buildSuggestions(BuildContext c) => _list(c);

  Widget _list(BuildContext c) {
    final r = searchTopics(query);
    if (r.isEmpty) return Center(child: Text(const L('No results', 'لا توجد نتائج').of(c)));
    return ListView(children: [
      for (final t in r)
        ListTile(
          leading: Icon(t.icon, color: teal),
          title: Text(t.title.of(c)),
          subtitle: Text(t.desc.of(c), maxLines: 1, overflow: TextOverflow.ellipsis),
          onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => TopicPage(t))),
        ),
    ]);
  }
}
