/// MEDYLA - Application de suivi d'observance thérapeutique
/// Configuration MaterialApp.router + thème
import 'package:flutter/material.dart';
import 'package:medyla/core/theme/app_theme.dart';
import 'package:medyla/presentation/routes/app_router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
    );
  }
}
