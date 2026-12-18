import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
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
}
