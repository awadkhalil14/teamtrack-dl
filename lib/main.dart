import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

const String kAppUrl = 'https://teamtrack.alwaysdata.net/';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TeamTrackApp());
}

class TeamTrackApp extends StatelessWidget {
  const TeamTrackApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'TeamTrack',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: const Color(0xFF22C55E), useMaterial3: true),
        home: const Home(),
      );
}

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late final WebViewController _c;
  bool _failed = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _c = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF0B1220))
      ..setNavigationDelegate(NavigationDelegate(
        onPageStarted: (_) => setState(() { _loading = true; _failed = false; }),
        onPageFinished: (_) => setState(() { _loading = false; _failed = false; }),
        // Only a main-frame failure means the app could not open the site. A failing
        // subresource (analytics, favicon, push) must never cover a page that loaded.
        onWebResourceError: (e) {
          if (e.isForMainFrame == true) setState(() { _failed = true; _loading = false; });
        },
      ))
      ..loadRequest(Uri.parse(kAppUrl));
  }

  void _reload() {
    setState(() { _failed = false; _loading = true; });
    _c.loadRequest(Uri.parse(kAppUrl));
  }

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) async {
          if (didPop) return;
          if (await _c.canGoBack()) await _c.goBack();
        },
        child: Scaffold(
          backgroundColor: const Color(0xFF0B1220),
          body: SafeArea(
            child: Stack(children: [
              WebViewWidget(controller: _c),
              if (_loading && !_failed) const Center(child: CircularProgressIndicator()),
              if (_failed)
                Container(
                  color: const Color(0xFF0B1220),
                  alignment: Alignment.center,
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    const Text('لا يوجد اتصال بالإنترنت',
                        style: TextStyle(fontSize: 20, color: Colors.white)),
                    const SizedBox(height: 12),
                    FilledButton(onPressed: _reload, child: const Text('إعادة المحاولة')),
                  ]),
                ),
            ]),
          ),
        ),
      );
}
