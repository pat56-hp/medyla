import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/app.dart';
import 'package:medyla/core/services/notification_service.dart';
import 'package:medyla/core/services/onboarding_store.dart';
import 'package:medyla/presentation/screens/onboarding/onboarding_flow.dart';
import 'package:medyla/presentation/widgets/navigation/bottom_dock.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('App démarre et affiche le dock de navigation', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // En-tête de l'accueil.
    expect(find.text('Medyla'), findsOneWidget);

    // 3 onglets du bottom dock + le bouton d'ajout.
    final dock = find.byType(BottomDock);
    expect(
      find.descendant(of: dock, matching: find.text('Accueil')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: dock, matching: find.text('Traitements')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: dock, matching: find.text('Profil')),
      findsOneWidget,
    );
  });

  testWidgets('Accueil sans débordement sur un petit écran', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Bonjour'), findsOneWidget);
  });

  testWidgets('Le calendrier n\'est pas un onglet du dock', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // Le mot "Calendrier" ne doit pas apparaître dans le dock.
    expect(find.text('Calendrier'), findsNothing);
  });

  testWidgets('Le calendrier s\'ouvre en plein écran', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Ouvrir le calendrier'));
    await tester.pumpAndSettle();

    expect(find.text('Calendrier'), findsOneWidget);
    expect(find.text('Aujourd\'hui'), findsOneWidget);

    // Referme le calendrier pour ne pas polluer le routeur des tests suivants.
    await tester.tap(find.byTooltip('Retour'));
    await tester.pumpAndSettle();
  });

  testWidgets('Calendrier sans débordement sur un petit écran', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Ouvrir le calendrier'));
    await tester.pumpAndSettle();

    expect(find.text('Aujourd\'hui'), findsOneWidget);
    expect(find.text('Complet'), findsOneWidget);
    expect(find.text('Aucune prise'), findsOneWidget);

    // Referme le calendrier pour ne pas polluer le routeur des tests suivants.
    await tester.tap(find.byTooltip('Retour'));
    await tester.pumpAndSettle();
  });

  testWidgets('Changement d\'onglet vers Traitements', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Traitements'));
    await tester.pumpAndSettle();

    // En-tête de l'écran Traitements + onglets de statut.
    expect(find.text('Traitements'), findsWidgets);
    expect(find.text('Tous'), findsOneWidget);
    expect(find.text('En cours'), findsWidgets);
    expect(find.text('En attente'), findsWidgets);
    expect(find.text('Terminés'), findsOneWidget);
  });

  testWidgets('Le détail d\'un traitement affiche ses onglets', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(BottomDock),
        matching: find.text('Traitements'),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Amoxicilline').first);
    await tester.pumpAndSettle();

    expect(find.text('PROCHAINE PRISE'), findsOneWidget);
    expect(find.text('Infos'), findsOneWidget);
    expect(find.text('Historique'), findsOneWidget);
    expect(find.text('Stock'), findsOneWidget);
    expect(find.text('Marquer comme pris'), findsOneWidget);

    await tester.tap(find.byTooltip('Retour'));
    await tester.pumpAndSettle();

    // Ne laisse pas la liste ouverte pour les tests suivants.
    await tester.tap(
      find.descendant(
        of: find.byType(BottomDock),
        matching: find.text('Accueil'),
      ),
    );
    await tester.pumpAndSettle();
  });

  testWidgets('Le profil affiche l\'identité et les réglages', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(BottomDock),
        matching: find.text('Profil'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Camille Martin'), findsWidgets);
    expect(find.text('Informations personnelles'), findsOneWidget);
    expect(find.text('Notifications'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Supprimer mes données'),
      320,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Supprimer mes données'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(BottomDock),
        matching: find.text('Accueil'),
      ),
    );
    await tester.pumpAndSettle();
  });

  testWidgets('Le wizard d\'ajout : catalogue, filtrage et parcours complet', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(LucideIcons.plus).first);
    await tester.pumpAndSettle();

    expect(find.text('Nouveau traitement'), findsOneWidget);
    expect(find.text('Étape 1 sur 5'), findsOneWidget);
    expect(find.text('Quel médicament ajoutez-vous ?'), findsOneWidget);
    expect(_primaryButton(tester, 'Continuer').onPressed, isNull);
    // Pas de bouton retour en bas à la première étape.
    expect(find.byTooltip('Étape précédente'), findsNothing);

    // Recherche insensible aux accents.
    await tester.enterText(find.byType(TextField).first, 'omeprazole');
    await tester.pumpAndSettle();
    expect(find.text('Oméprazole 20 mg'), findsOneWidget);
    expect(find.text('Doliprane 500 mg'), findsNothing);

    // Efface puis sélectionne Doliprane.
    await tester.tap(find.byIcon(LucideIcons.circleX));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Doliprane 500 mg'));
    await tester.pumpAndSettle();
    expect(_primaryButton(tester, 'Continuer').onPressed, isNotNull);

    // Étape 2 — préremplie par le catalogue.
    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();
    expect(find.text('Forme et dosage'), findsOneWidget);
    expect(find.text('Étape 2 sur 5'), findsOneWidget);
    expect(find.byTooltip('Étape précédente'), findsOneWidget);
    expect(_primaryButton(tester, 'Continuer').onPressed, isNotNull);

    // Étape 3 — fréquence.
    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();
    expect(find.text('À quelle fréquence ?'), findsOneWidget);
    expect(_primaryButton(tester, 'Continuer').onPressed, isNull);
    await tester.tap(find.text('Heures fixes'));
    await tester.pumpAndSettle();
    expect(_primaryButton(tester, 'Continuer').onPressed, isNull);
    await tester.tap(find.text('08:00'));
    await tester.pumpAndSettle();
    expect(_primaryButton(tester, 'Continuer').onPressed, isNotNull);

    // Étape 4 — dates & instructions (sélecteur de date inclus).
    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();
    expect(find.text('Sur quelle période ?'), findsOneWidget);
    await tester.tap(find.text('Autre date'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Mois suivant'), findsOneWidget);
    await tester.tap(find.text('Choisir'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Mois suivant'), findsNothing);
    await tester.tap(find.text('Demain'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('7 jours'));
    await tester.pumpAndSettle();
    expect(find.text('Étape 4 sur 5'), findsOneWidget);

    // Étape 5 — résumé.
    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();
    expect(find.text('Tout est prêt'), findsOneWidget);
    expect(find.text('Doliprane 500 mg'), findsWidgets);
    expect(find.text('Comprimé'), findsOneWidget);
    expect(find.text('Heures fixes'), findsOneWidget);
    expect(find.text('08:00'), findsOneWidget);
    expect(find.text('7 jours'), findsOneWidget);
    expect(find.text('Ajouter le traitement'), findsOneWidget);

    await tester.tap(find.text('Ajouter le traitement'));
    await tester.pumpAndSettle();
    expect(find.text('Traitement ajouté'), findsOneWidget);
    expect(find.text('Bonjour'), findsOneWidget);

    // Laisse la confirmation se refermer.
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  });

  testWidgets(
    'Wizard : saisie manuelle, retour et petit écran sans débordement',
    (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(LucideIcons.plus).first);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Nouveau traitement'), findsOneWidget);

      await tester.tap(find.text('Saisie manuelle'));
      await tester.pumpAndSettle();
      expect(find.text('NOM DU MÉDICAMENT'), findsOneWidget);
      expect(_primaryButton(tester, 'Continuer').onPressed, isNull);

      await tester.enterText(find.byType(TextField).first, 'Test Med');
      await tester.pumpAndSettle();
      expect(_primaryButton(tester, 'Continuer').onPressed, isNotNull);

      await tester.tap(find.text('Continuer'));
      await tester.pumpAndSettle();
      expect(find.text('Forme et dosage'), findsOneWidget);
      expect(tester.takeException(), isNull);
      expect(_primaryButton(tester, 'Continuer').onPressed, isNull);

      await tester.ensureVisible(find.text('Gélule'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Gélule'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byType(TextField).first);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, '500 mg');
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(_primaryButton(tester, 'Continuer').onPressed, isNotNull);

      await tester.tap(find.text('Continuer'));
      await tester.pumpAndSettle();
      expect(find.text('À quelle fréquence ?'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Si besoin'));
      await tester.pumpAndSettle();
      expect(find.text('Maximum par jour'), findsOneWidget);
      expect(tester.takeException(), isNull);
      expect(_primaryButton(tester, 'Continuer').onPressed, isNotNull);

      await tester.tap(find.text('Continuer'));
      await tester.pumpAndSettle();
      expect(find.text('Sur quelle période ?'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Retour étape par étape via le bouton à côté de Continuer :
      // l'état de la saisie manuelle est conservé.
      await tester.tap(find.byTooltip('Étape précédente'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Étape précédente'));
      await tester.pumpAndSettle();
      expect(find.text('Forme et dosage'), findsOneWidget);
      await tester.tap(find.byTooltip('Étape précédente'));
      await tester.pumpAndSettle();
      expect(find.text('Quel médicament ajoutez-vous ?'), findsOneWidget);
      expect(find.byTooltip('Étape précédente'), findsNothing);
      expect(find.text('Test Med'), findsOneWidget);

      await tester.tap(find.byTooltip('Retour'));
      await tester.pumpAndSettle();
      expect(find.text('Bonjour'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Accueil : la cloche remplace la flamme et ouvre les rappels', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.byIcon(LucideIcons.flame), findsNothing);
    expect(find.byTooltip('Notifications'), findsOneWidget);

    await tester.tap(find.byTooltip('Notifications'));
    await tester.pumpAndSettle();
    expect(find.text('Activer les rappels ?'), findsOneWidget);
    expect(find.text('Passer'), findsNothing);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byTooltip('Retour'));
    await tester.pumpAndSettle();
    expect(find.text('Bonjour'), findsOneWidget);

    // « Plus tard » revient à l'accueil sans snackbar.
    await tester.tap(find.byTooltip('Notifications'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Plus tard'));
    await tester.pumpAndSettle();
    expect(find.text('Bonjour'), findsOneWidget);
    expect(find.text('Rappels activés'), findsNothing);

    // Sans plugin disponible (tests), l'activation retombe proprement.
    await tester.tap(find.byTooltip('Notifications'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Activer les notifications'));
    await tester.pumpAndSettle();
    expect(find.text('Notifications non activées'), findsOneWidget);
    expect(find.text('Bonjour'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  });

  testWidgets('Onboarding : accessible depuis le profil, slides et Passer', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final semantics = tester.ensureSemantics();
    final store = _FakeOnboardingStore();

    await tester.pumpWidget(MyApp(onboardingStore: store));
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(BottomDock),
        matching: find.text('Profil'),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Revoir l\'introduction'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Revoir l\'introduction'));
    await tester.pumpAndSettle();

    expect(find.text('Vos traitements, au quotidien'), findsOneWidget);
    expect(find.bySemanticsLabel('Page 1 sur 3'), findsOneWidget);
    expect(find.text('Suivant'), findsOneWidget);
    expect(find.text('Passer'), findsOneWidget);
    expect(find.byTooltip('Retour'), findsOneWidget);
    // Le bouton et les points sont fixes, hors du PageView.
    expect(
      find.descendant(
        of: find.byType(PageView),
        matching: find.text('Suivant'),
      ),
      findsNothing,
    );

    // Retour depuis la 1re slide : revient à l'écran précédent (Profil).
    await tester.tap(find.byTooltip('Retour'));
    await tester.pumpAndSettle();
    expect(find.text('Revoir l\'introduction'), findsOneWidget);
    expect(find.text('Vos traitements, au quotidien'), findsNothing);

    await tester.tap(find.text('Revoir l\'introduction'));
    await tester.pumpAndSettle();
    expect(find.text('Vos traitements, au quotidien'), findsOneWidget);

    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(find.text('Des rappels au bon moment'), findsOneWidget);
    expect(find.bySemanticsLabel('Page 2 sur 3'), findsOneWidget);

    // Retour depuis la 2e slide : revient à la 1re slide.
    await tester.tap(find.byTooltip('Retour'));
    await tester.pumpAndSettle();
    expect(find.text('Vos traitements, au quotidien'), findsOneWidget);
    expect(find.bySemanticsLabel('Page 1 sur 3'), findsOneWidget);

    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();

    // Swipe vers la 3e slide.
    await tester.drag(find.byType(PageView), const Offset(-320, 0));
    await tester.pumpAndSettle();
    expect(find.text('Votre stock sous contrôle'), findsOneWidget);
    expect(find.bySemanticsLabel('Page 3 sur 3'), findsOneWidget);
    expect(find.text('Continuer'), findsOneWidget);
    expect(find.text('Suivant'), findsNothing);

    // Passer termine l'onboarding et revient à l'accueil.
    await tester.tap(find.text('Passer'));
    await tester.pumpAndSettle();
    expect(find.text('Bonjour'), findsOneWidget);
    expect(find.byType(BottomDock), findsOneWidget);
    expect(store.seen, isTrue);
    semantics.dispose();
  });

  testWidgets('Onboarding : parcours complet et rappels activés', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final service = _FakeNotificationService(granted: true);
    final store = _FakeOnboardingStore();
    await tester.pumpWidget(_onboardingApp(service, store: store));
    await tester.pumpAndSettle();

    expect(find.text('Vos traitements, au quotidien'), findsOneWidget);
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(find.text('Votre stock sous contrôle'), findsOneWidget);

    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();
    expect(find.text('Activer les rappels ?'), findsOneWidget);
    expect(find.text('Passer'), findsNothing);
    expect(find.text('Rappels de prise'), findsOneWidget);
    expect(find.text('Alertes de stock'), findsOneWidget);
    expect(find.text('Vie privée'), findsOneWidget);
    expect(find.text('Plus tard'), findsOneWidget);

    await tester.tap(find.text('Activer les notifications'));
    await tester.pumpAndSettle();
    expect(service.requests, 1);
    expect(store.seen, isTrue);
    expect(find.text('Rappels activés'), findsOneWidget);
    expect(find.text('Accueil de test'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  });

  testWidgets('Onboarding : petit écran sans débordement et refus géré', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final service = _FakeNotificationService(granted: false);
    final store = _FakeOnboardingStore();
    await tester.pumpWidget(_onboardingApp(service, store: store));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();
    expect(find.text('Activer les rappels ?'), findsOneWidget);
    expect(find.text('Passer'), findsNothing);
    expect(find.byTooltip('Retour'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Retour depuis l'écran de priming : revient à la 3e slide.
    await tester.tap(find.byTooltip('Retour'));
    await tester.pumpAndSettle();
    expect(find.text('Votre stock sous contrôle'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();
    expect(find.text('Activer les rappels ?'), findsOneWidget);

    await tester.ensureVisible(find.text('Activer les notifications'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Activer les notifications'));
    await tester.pumpAndSettle();
    expect(service.requests, 1);
    expect(store.seen, isTrue);
    expect(find.text('Notifications non activées'), findsOneWidget);
    expect(find.text('Accueil de test'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  });

  test('OnboardingStore mémorise le drapeau dans les préférences', () async {
    SharedPreferences.setMockInitialValues({});
    final store = OnboardingStore();
    expect(await store.hasSeen(), isFalse);
    await store.markSeen();
    expect(await store.hasSeen(), isTrue);
  });

  testWidgets(
    'Premier lancement : onboarding puis accueil aux lancements suivants',
    (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final store = _FakeOnboardingStore();
      await tester.pumpWidget(
        MyApp(showOnboarding: true, onboardingStore: store),
      );
      await tester.pumpAndSettle();

      // L'onboarding s'ouvre en racine : pas de retour sur la 1re slide.
      expect(find.text('Vos traitements, au quotidien'), findsOneWidget);
      expect(find.byTooltip('Retour'), findsNothing);
      expect(find.text('Passer'), findsOneWidget);

      // Dès la 2e slide, le retour apparaît et revient à la 1re.
      await tester.tap(find.text('Suivant'));
      await tester.pumpAndSettle();
      expect(find.text('Des rappels au bon moment'), findsOneWidget);
      expect(find.byTooltip('Retour'), findsOneWidget);
      await tester.tap(find.byTooltip('Retour'));
      await tester.pumpAndSettle();
      expect(find.text('Vos traitements, au quotidien'), findsOneWidget);
      expect(find.byTooltip('Retour'), findsNothing);

      // Passer marque l'onboarding comme vu et ouvre l'accueil.
      await tester.tap(find.text('Passer'));
      await tester.pumpAndSettle();
      expect(store.seen, isTrue);
      expect(find.text('Bonjour'), findsOneWidget);
      expect(find.byType(BottomDock), findsOneWidget);

      // Lancement suivant : accueil direct, pas d'onboarding.
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();
      expect(find.text('Bonjour'), findsOneWidget);
      expect(find.text('Vos traitements, au quotidien'), findsNothing);
    },
  );
}

class _FakeOnboardingStore extends OnboardingStore {
  bool seen = false;

  @override
  Future<bool> hasSeen() async => seen;

  @override
  Future<void> markSeen() async {
    seen = true;
  }
}

class _FakeNotificationService extends NotificationService {
  _FakeNotificationService({required this.granted});

  final bool granted;
  int requests = 0;

  @override
  Future<bool> requestPermission() async {
    requests++;
    return granted;
  }
}

Widget _onboardingApp(NotificationService service, {OnboardingStore? store}) {
  final router = GoRouter(
    initialLocation: '/onboarding',
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => OnboardingFlow(
          notificationService: service,
          onboardingStore: store,
        ),
      ),
      GoRoute(
        path: '/today',
        builder: (context, state) =>
            const Scaffold(body: Center(child: Text('Accueil de test'))),
      ),
    ],
  );
  return MaterialApp.router(routerConfig: router);
}

FilledButton _primaryButton(WidgetTester tester, String label) {
  return tester.widget<FilledButton>(
    find
        .ancestor(
          of: find.text(label),
          matching: find.byWidgetPredicate((widget) => widget is FilledButton),
        )
        .first,
  );
}
