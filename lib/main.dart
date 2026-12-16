import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/auth_screen.dart';
import 'screens/main_shell.dart';
import 'screens/splash_screen.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PizzaPlaceGoApp());
}

class PizzaPlaceGoApp extends StatefulWidget {
  const PizzaPlaceGoApp({
    super.key,
    this.skipSplash = false,
    this.initialSignedIn = false,
    this.dateOverride,
  });

  /// Useful in automated tests to jump straight past the seasonal splash screen.
  final bool skipSplash;

  /// Defaults to `false` so after the SplashScreen the user lands on AuthScreen.
  final bool initialSignedIn;

  /// Optional date override for testing December vs Jan–Nov seasonal splash logos.
  final DateTime? dateOverride;

  @override
  State<PizzaPlaceGoApp> createState() => _PizzaPlaceGoAppState();
}

class _PizzaPlaceGoAppState extends State<PizzaPlaceGoApp> {
  late final AppState _appState;
  late bool _showSplash;

  @override
  void initState() {
    super.initState();
    _appState = AppState(initialSignedIn: widget.initialSignedIn);
    _showSplash = !widget.skipSplash;
  }

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      notifier: _appState,
      child: AnimatedBuilder(
        animation: _appState,
        builder: (context, _) {
          final isDark = _appState.isWebDarkTheme;
          SystemChrome.setSystemUIOverlayStyle(
            isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
          );
          return MaterialApp(
            title: 'Pizza Place Go',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.buildTheme(isWebDark: isDark),
            home: AnimatedSwitcher(
              duration: const Duration(milliseconds: 450),
              child: _showSplash
                  ? SplashScreen(
                      key: const ValueKey('splash'),
                      dateOverride: widget.dateOverride,
                      onFinished: () {
                        if (mounted) {
                          setState(() => _showSplash = false);
                        }
                      },
                    )
                  : (_appState.isSignedIn
                      ? const MainShell(key: ValueKey('main_shell'))
                      : const AuthScreen(key: ValueKey('auth'))),
            ),
          );
        },
      ),
    );
  }
}
