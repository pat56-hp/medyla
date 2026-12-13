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

  testWidgets('Le calendrier n\'est pas un onglet du dock', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // Le mot "Calendrier" ne doit pas apparaître dans le dock.
    expect(find.text('Calendrier'), findsNothing);
  });

  testWidgets('Changement d\'onglet vers Traitements', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Traitements'));
    await tester.pumpAndSettle();

    // En-tête de l'écran Traitements + bouton filtre.
    expect(find.text('Filtre'), findsOneWidget);
  });
}
