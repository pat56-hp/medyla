import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medyla/core/services/onboarding_store.dart';
import 'package:medyla/presentation/screens/calendar/calendar_screen.dart';
import 'package:medyla/presentation/screens/dev/ui_kit_screen.dart';
import 'package:medyla/presentation/screens/home/home_screen.dart';
import 'package:medyla/presentation/screens/medication/add_medication_wizard.dart';
import 'package:medyla/presentation/screens/onboarding/notification_priming_screen.dart';
import 'package:medyla/presentation/screens/onboarding/onboarding_flow.dart';
import 'package:medyla/presentation/screens/profile/profile_screen.dart';
import 'package:medyla/presentation/screens/treatments/treatment_detail_screen.dart';
import 'package:medyla/presentation/screens/treatments/treatments_list_screen.dart';
import 'package:medyla/presentation/widgets/navigation/bottom_dock.dart';

/// Routes de l'application.
///
/// - Shell à 3 onglets : Accueil, Traitements, Profil.
/// - Le calendrier n'est PAS un onglet : il s'ouvre en plein écran depuis
///   la ligne de jours de l'accueil.
/// - Le bouton « + » du dock ouvre le wizard d'ajout de traitement.
class AppRouter {
  static const String home = '/today';
  static const String treatments = '/treatments';
  static const String profile = '/profile';
  static const String calendar = '/calendar';
  static const String addMedication = '/medication/add';
  static const String onboarding = '/onboarding';
  static const String notifications = '/notifications';
  static const String treatmentDetail = '/treatments/:id';
  static const String uiKit = '/ui-kit';

  static GoRouter createRouter({
    bool showOnboarding = false,
    OnboardingStore? onboardingStore,
  }) {
    final store = onboardingStore ?? OnboardingStore();
    return GoRouter(
      initialLocation: showOnboarding ? onboarding : home,
      routes: [
        ShellRoute(
          builder: (context, state, child) => AppShell(child: child),
          routes: [
            GoRoute(
              path: home,
              name: 'home',
              builder: (context, state) => const HomeScreen(),
            ),
            GoRoute(
              path: treatments,
              name: 'treatments',
              builder: (context, state) => const TreatmentsListScreen(),
            ),
            GoRoute(
              path: profile,
              name: 'profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
        GoRoute(
          path: calendar,
          name: 'calendar',
          builder: (context, state) => const CalendarScreen(),
        ),
        GoRoute(
          path: treatmentDetail,
          name: 'treatmentDetail',
          builder: (context, state) =>
              TreatmentDetailScreen(id: state.pathParameters['id'] ?? ''),
        ),
        GoRoute(
          path: addMedication,
          name: 'addMedication',
          builder: (context, state) => const AddMedicationWizard(),
        ),
        GoRoute(
          path: onboarding,
          name: 'onboarding',
          builder: (context, state) => OnboardingFlow(onboardingStore: store),
        ),
        GoRoute(
          path: notifications,
          name: 'notifications',
          builder: (context, state) => const NotificationPrimingScreen(),
        ),
        GoRoute(
          path: uiKit,
          name: 'uiKit',
          builder: (context, state) => const UiKitScreen(),
        ),
      ],
    );
  }
}

/// Coquille commune : contenu + dock de navigation bas.
class AppShell extends StatelessWidget {
  const AppShell({required this.child, super.key});

  final Widget child;

  static const List<String> _tabRoutes = [
    AppRouter.home,
    AppRouter.treatments,
    AppRouter.profile,
  ];

  int _indexFor(String location) {
    if (location.startsWith(AppRouter.treatments)) return 1;
    if (location.startsWith(AppRouter.profile)) return 2;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final index = _indexFor(location);

    return Scaffold(
      extendBody: true,
      body: child,
      bottomNavigationBar: BottomDock(
        selectedIndex: index,
        onTabSelected: (i) => context.go(_tabRoutes[i]),
        onAddPressed: () => context.push(AppRouter.addMedication),
      ),
    );
  }
}
