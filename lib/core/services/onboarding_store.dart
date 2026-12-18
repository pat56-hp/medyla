import 'package:shared_preferences/shared_preferences.dart';

/// Mémorise si l'onboarding a déjà été vu (drapeau du premier lancement).
class OnboardingStore {
  OnboardingStore({Future<SharedPreferences> Function()? loader})
    : _loader = loader ?? SharedPreferences.getInstance;

  static const String seenKey = 'onboarding_seen';

  final Future<SharedPreferences> Function() _loader;

  Future<bool> hasSeen() async {
    final prefs = await _loader();
    return prefs.getBool(seenKey) ?? false;
  }

  Future<void> markSeen() async {
    final prefs = await _loader();
    await prefs.setBool(seenKey, true);
  }
}
