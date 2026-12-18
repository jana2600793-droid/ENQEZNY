import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import '../../core/localization/l10n.dart';
import '../../core/theme/theme.dart';
import '../../shared/widgets/widgets.dart';

class Place {
  final String name, type, addr;
  final LatLng pos;
  final double km;
  Place(this.name, this.type, this.addr, this.pos, this.km);
}

class NearbyPage extends StatefulWidget {
  const NearbyPage({super.key});
  @override
  State<NearbyPage> createState() => _NearbyState();
}

class _NearbyState extends State<NearbyPage> {
  LatLng? me;
  List<Place> places = [];
  bool loading = false;
  String? err;
  final q = TextEditingController();

  @override
  void initState() {
    super.initState();
    locate();
  }

  Future<void> locate() async {
    setState(() { loading = true; err = null; });
    try {
      if (!await Geolocator.isLocationServiceEnabled()) throw 'off';
      var p = await Geolocator.checkPermission();
      if (p == LocationPermission.denied) p = await Geolocator.requestPermission();
      if (p == LocationPermission.denied || p == LocationPermission.deniedForever) throw 'denied';
      final pos = await Geolocator.getCurrentPosition();
      await load(LatLng(pos.latitude, pos.longitude));
    } catch (e) {
      if (mounted) setState(() { loading = false; err = (e == 'off' || e == 'denied') ? e as String : 'error'; });
    }
  }

  Future<void> load(LatLng c) async {
    setState(() { loading = true; err = null; me = c; });
    try {
      final qy = '[out:json][timeout:20];nwr["amenity"~"^(hospital|pharmacy)\$"](around:4000,${c.latitude},${c.longitude});out center 40;';
      final r = await http.post(Uri.parse('https://overpass-api.de/api/interpreter'), body: {'data': qy}).timeout(const Duration(seconds: 25));
      if (r.statusCode != 200) throw 'error';
      final out = <Place>[];
      for (final e in (jsonDecode(r.body)['elements'] as List)) {
        final t = (e['tags'] as Map?) ?? {};
        final lat = e['lat'] ?? e['center']?['lat'];
        final lon = e['lon'] ?? e['center']?['lon'];
        if (lat == null || lon == null) continue;
        final addr = [t['addr:street'], t['addr:city']].where((x) => x != null).join(', ');
        out.add(Place((t['name'] ?? t['name:en'] ?? '') as String, t['amenity'] as String, addr, LatLng((lat as num).toDouble(), (lon as num).toDouble()),
            Geolocator.distanceBetween(c.latitude, c.longitude, (lat).toDouble(), (lon as num).toDouble()) / 1000));
      }
      out.sort((a, b) => a.km.compareTo(b.km));
      if (mounted) setState(() { places = out; loading = false; });
    } catch (_) {
      if (mounted) setState(() { loading = false; err = 'error'; });
    }
  }

  Future<void> manual() async {
    if (q.text.trim().isEmpty) return;
    setState(() { loading = true; err = null; });
    try {
      final r = await http.get(Uri.parse('https://nominatim.openstreetmap.org/search?format=json&limit=1&q=${Uri.encodeQueryComponent(q.text)}'), headers: {'User-Agent': 'enqezny-student-app'}).timeout(const Duration(seconds: 15));
      final l = jsonDecode(r.body) as List;
      if (l.isEmpty) { setState(() { loading = false; err = 'nf'; }); return; }
      await load(LatLng(double.parse(l[0]['lat']), double.parse(l[0]['lon'])));
    } catch (_) {
      if (mounted) setState(() { loading = false; err = 'error'; });
    }
  }

  String msg(BuildContext c) => switch (err) {
        'denied' => const L('Location permission denied. Allow it in settings or search for your area below.', 'تم رفض إذن الموقع. اسمح به من الإعدادات أو ابحث عن منطقتك بالأسفل.').of(c),
        'off' => const L('Location services are off. Turn on GPS or search for your area below.', 'خدمة الموقع مغلقة. شغّل الـ GPS أو ابحث عن منطقتك بالأسفل.').of(c),
        'nf' => const L('Place not found.', 'لم يتم العثور على المكان.').of(c),
        _ => const L('Something went wrong. Check your internet connection and try again.', 'حدث خطأ. تأكد من الإنترنت وحاول مرة أخرى.').of(c),
      };

  @override
  Widget build(BuildContext c) => Scaffold(
        appBar: AppBar(title: Text(const L('Nearby Help', 'أقرب مساعدة').of(c))),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          const CallButton(),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: TextField(controller: q, onSubmitted: (_) => manual(), decoration: InputDecoration(hintText: const L('Search area or city', 'ابحث عن منطقة أو مدينة').of(c), border: const OutlineInputBorder()))),
            const SizedBox(width: 8),
            IconButton.filled(onPressed: manual, icon: const Icon(Icons.search)),
            IconButton.outlined(onPressed: locate, icon: const Icon(Icons.my_location)),
          ]),
          const SizedBox(height: 12),
          if (loading) const Center(child: CircularProgressIndicator()),
          if (err != null)
            Card(
              color: red.withOpacity(.1),
              child: Padding(padding: const EdgeInsets.all(12), child: Column(children: [
                Text(msg(c)),
                if (err == 'denied') TextButton(onPressed: Geolocator.openAppSettings, child: Text(const L('Open settings', 'فتح الإعدادات').of(c))),
              ])),
            ),
          if (me != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                height: 240,
                child: FlutterMap(
                  key: ValueKey(me),
                  options: MapOptions(initialCenter: me!, initialZoom: 14),
                  children: [
                    TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'com.gp9.enqezny'),
                    MarkerLayer(markers: [
                      Marker(point: me!, width: 36, height: 36, child: const Icon(Icons.my_location, color: teal)),
                      for (final p in places) Marker(point: p.pos, width: 36, height: 36, child: Icon(p.type == 'hospital' ? Icons.local_hospital : Icons.local_pharmacy, color: red)),
                    ]),
                    const RichAttributionWidget(attributions: [TextSourceAttribution('© OpenStreetMap contributors')]),
                  ],
                ),
              ),
            ),
          if (me != null && !loading && err == null && places.isEmpty) Padding(padding: const EdgeInsets.all(16), child: Text(const L('No hospitals or pharmacies found within 4 km.', 'لا توجد مستشفيات أو صيدليات في نطاق 4 كم.').of(c))),
          for (final p in places)
            ListTile(
              leading: Icon(p.type == 'hospital' ? Icons.local_hospital : Icons.local_pharmacy, color: red),
              title: Text(p.name.isEmpty ? const L('Unnamed', 'بدون اسم').of(c) : p.name),
              subtitle: Text('${p.type == 'hospital' ? const L('Hospital', 'مستشفى').of(c) : const L('Pharmacy', 'صيدلية').of(c)} • ${p.km.toStringAsFixed(1)} km${p.addr.isEmpty ? '' : '\n${p.addr}'}'),
              isThreeLine: p.addr.isNotEmpty,
              trailing: IconButton(icon: const Icon(Icons.directions, color: teal), onPressed: () => openUrl(c, 'https://www.google.com/maps/dir/?api=1&destination=${p.pos.latitude},${p.pos.longitude}')),
            ),
          const SizedBox(height: 10),
          Text(const L('Data: OpenStreetMap contributors. Opening hours and availability are not guaranteed.', 'البيانات: مساهمو OpenStreetMap. مواعيد العمل والتوافر غير مضمونة.').of(c), style: const TextStyle(fontSize: 12)),
        ]),
      );
}
