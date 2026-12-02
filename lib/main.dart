import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/router/app_router.dart';
import 'package:pishkhan_mobile/core/router/router_session.dart';
import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

Future<void> main() async {
  // Install the preview binding before any plugin or framework initialization.
  DevicePreview.enable(
    enabled:
        kDebugMode &&
        const bool.fromEnvironment('DEVICE_PREVIEW', defaultValue: true),
  );
  configureDependencies();
  final session = await RouterSession.restore();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(PishkhanApp(session: session));
}

class PishkhanApp extends StatefulWidget {
  const PishkhanApp({super.key, this.session});

  /// The application owns and disposes the session restored at startup.
  final RouterSession? session;

  @override
  State<PishkhanApp> createState() => _PishkhanAppState();
}

class _PishkhanAppState extends State<PishkhanApp> with WidgetsBindingObserver {
  late final _session = widget.session ?? RouterSession.managed();
  late final _router = createAppRouter(session: _session);
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _session.checkExpiration();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _router.dispose();
    _session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => S.current.appTitle,
      locale: const Locale('fa'),
      supportedLocales: S.delegate.supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      theme: AppTheme.light(),
      builder: (context, child) => MediaQuery.withClampedTextScaling(
        minScaleFactor: 1.0,
        maxScaleFactor: 1.15,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle(
              statusBarColor: context.colors.surface,
              statusBarIconBrightness: Brightness.dark,
              statusBarBrightness: Brightness.light,
              systemStatusBarContrastEnforced: false,
            ),
            child: child ?? const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}

/// Kept as a compatibility entry point for existing app tests and integrations.
class MyApp extends PishkhanApp {
  const MyApp({super.key});
}
