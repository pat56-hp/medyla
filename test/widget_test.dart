import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/app.dart';
import 'package:medyla/presentation/widgets/navigation/bottom_dock.dart';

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
