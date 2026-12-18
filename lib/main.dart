// MEDYLA - Application de suivi d'observance thérapeutique
// Point d'entrée principal de l'application Flutter
import 'package:flutter/material.dart';
import 'package:medyla/app.dart';
import 'package:medyla/core/services/onboarding_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final onboardingStore = OnboardingStore();
  var showOnboarding = false;
  try {
    showOnboarding = !await onboardingStore.hasSeen();
  } on Object catch (_) {
    // Stockage indisponible : on n'affiche pas l'onboarding pour ne pas
    // bloquer le démarrage.
    showOnboarding = false;
  }
  runApp(
    MyApp(showOnboarding: showOnboarding, onboardingStore: onboardingStore),
  );
}
