import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/localization/l10n.dart';
import '../../core/theme/theme.dart';

Future<void> openUrl(BuildContext c, String url) async {
  var ok = false;
  try {
    ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  } catch (_) {}
  if (!ok && c.mounted) {
    ScaffoldMessenger.of(c).showSnackBar(SnackBar(
        content: Text(const L('Could not open this', 'تعذر فتح الرابط').of(c))));
  }
}

/// Placeholder logo. Replace with Image.asset('assets/logo.png') once the official logo is added.
class Logo extends StatelessWidget {
  final double size;
  const Logo({super.key, this.size = 40});
  @override
  Widget build(BuildContext c) => Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(color: red, shape: BoxShape.circle),
        child: Icon(Icons.medical_services, color: Colors.white, size: size * .55),
      );
}

class CallButton extends StatelessWidget {
  const CallButton({super.key});
  @override
  Widget build(BuildContext c) => FilledButton.icon(
        style: FilledButton.styleFrom(backgroundColor: red, foregroundColor: Colors.white, minimumSize: const Size.fromHeight(60)),
        onPressed: () => openUrl(c, 'tel:123'),
        icon: const Icon(Icons.call),
        label: Text(const L('Call ambulance 123', 'اتصل بالإسعاف 123').of(c),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      );
}

class Disclaimer extends StatelessWidget {
  const Disclaimer({super.key});
  @override
  Widget build(BuildContext c) => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: red.withOpacity(.1), borderRadius: BorderRadius.circular(12)),
        child: Text(
            const L('ENQEZNY is for first-aid education only. It does not replace doctors, paramedics or emergency services. In a life-threatening emergency, call for help first.',
                    'إنقذني للتوعية بالإسعافات الأولية فقط، ولا يغني عن الأطباء أو المسعفين أو خدمات الطوارئ. في الحالات المهددة للحياة اتصل بالإسعاف أولاً.')
                .of(c),
            style: const TextStyle(fontSize: 12.5)),
      );
}
