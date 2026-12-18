/// MEDYLA - Application de suivi d'observance thérapeutique
/// Configuration MaterialApp.router + thème
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medyla/core/services/onboarding_store.dart';
import 'package:medyla/core/theme/app_theme.dart';
import 'package:medyla/presentation/routes/app_router.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key, this.showOnboarding = false, this.onboardingStore});

  /// Affiche l'onboarding au démarrage (premier lancement).
  final bool showOnboarding;

  /// Store injectable (tests) ; réel par défaut.
  final OnboardingStore? onboardingStore;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = AppRouter.createRouter(
      showOnboarding: widget.showOnboarding,
      onboardingStore: widget.onboardingStore,
    );
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
    );
  }
}
