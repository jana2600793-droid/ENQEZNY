import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/services/settings.dart';
import 'core/theme/theme.dart';
import 'features/home/home_page.dart';
import 'shared/widgets/widgets.dart';
import 'core/localization/l10n.dart';

class App extends StatelessWidget {
  final Settings s;
  const App(this.s, {super.key});
  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: s,
        builder: (_, __) => MaterialApp(
          title: 'ENQEZNY',
          debugShowCheckedModeBanner: false,
          locale: s.locale,
          supportedLocales: const [Locale('ar'), Locale('en')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: buildTheme(Brightness.light),
          darkTheme: buildTheme(Brightness.dark),
          themeMode: s.mode,
          home: Splash(s),
        ),
      );
}

class Splash extends StatefulWidget {
  final Settings s;
  const Splash(this.s, {super.key});
  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(PageRouteBuilder(
        pageBuilder: (_, __, ___) => HomePage(widget.s),
        transitionsBuilder: (_, a, __, child) => FadeTransition(opacity: a, child: child),
      ));
    });
  }

  @override
  Widget build(BuildContext c) => Scaffold(
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Logo(size: 96),
            const SizedBox(height: 16),
            const Text('ENQEZNY', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: teal)),
            const SizedBox(height: 8),
            Text(const L('When someone needs help, make the next step easier.', 'لما حد يحتاج مساعدة، خلّي الخطوة الجاية أسهل.').of(c),
                textAlign: TextAlign.center),
          ]),
        ),
      );
}
