import 'package:flutter/material.dart';
import '../../core/localization/l10n.dart';
import '../../shared/widgets/widgets.dart';

class VideoItem {
  final L title;
  final String category, url; // url must be a verified link from WHO / Red Cross / NHS etc.
  const VideoItem(this.title, this.category, this.url);
}

/// Add only verified, medically reviewed videos here. Left empty on purpose:
/// the app never shows fake videos.
const videos = <VideoItem>[];

class VideosPage extends StatelessWidget {
  const VideosPage({super.key});
  @override
  Widget build(BuildContext c) => Scaffold(
        appBar: AppBar(title: Text(const L('Educational Videos', 'فيديوهات تعليمية').of(c))),
        body: videos.isEmpty
            ? Center(
                child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(const L('No verified videos are available yet. Videos will appear here once reviewed sources are added.', 'لا توجد فيديوهات موثّقة حالياً. ستظهر هنا بعد إضافة مصادر موثوقة ومراجَعة.').of(c), textAlign: TextAlign.center),
              ))
            : ListView(children: [
                for (final v in videos)
                  ListTile(leading: const Icon(Icons.play_circle), title: Text(v.title.of(c)), subtitle: Text(v.category), onTap: () => openUrl(c, v.url)),
              ]),
      );
}
