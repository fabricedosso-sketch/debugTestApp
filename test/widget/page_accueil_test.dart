import 'package:flutter/material.dart';

// Package pour faire les tests
import 'package:flutter_test/flutter_test.dart';

import 'package:debug_test_app/main.dart';

void main() {
  group('Test de PageAcceuil', () {

    // TEST DE DÉBOGAGE - À lancer en premier
    testWidgets('DEBUG - Voir le format d\'affichage', (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(800, 2000));
      await tester.pumpWidget(MonApplication());
      
      print('Début du test - Vérification du format d\'affichage des éléments dans la ListTile');
      print('\n========== FORMAT D\'AFFICHAGE ==========');
      
      // Trouver tous les ListTiles
      final listTiles = find.byType(ListTile);
      print('Nombre de ListTiles: ${listTiles.evaluate().length}');
      
      // Afficher le contenu de chaque ListTile
      for (int i = 0; i < listTiles.evaluate().length; i++) {
        print('\n--- ListTile $i ---');
        final textsInTile = find.descendant(
          of: listTiles.at(i),
          matching: find.byType(Text),
        );
        
        for (var textWidget in textsInTile.evaluate()) {
          final widget = textWidget.widget as Text;
          if (widget.data != null) {
            print('  "${widget.data}"');
          }
        }
      }


      print('Fin de la vérification du format d\'affichage des éléemnts');

      print('=========================================\n');
    });

    testWidgets('La page d\'accueil s\'affiche avec tous ses éléments', 
        (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      print('Début du test d\'affichage des éléments de la page d\'acceuil !');

      // Vérifie la présence de l'AppBar
      expect(find.byType(AppBar), findsOneWidget);
      
      // Vérifie le titre de l'AppBar
      expect(find.text('Liste des étudiants'), findsOneWidget);
      
      // Vérifie la présence du texte d'introduction
      expect(find.text('Liste des étudiants et de leurs moyennes :'), findsOneWidget);
      
      // Vérifie la présence de la ListView
      expect(find.byType(ListView), findsOneWidget);
      
      // Vérifie la présence du bouton de calcul de moyenne
      expect(find.text('Calculer la moyenne de la classe'), findsOneWidget);

      print('La page d\'affcihe correctement avec tous les éléments !');
    });

    testWidgets('Affiche tous les étudiants', (WidgetTester tester) async {
      // Build de l'application
      await tester.pumpWidget(MonApplication());

      print('Début du test d\'affichage des étudiants !');

      // Vérifier que chaque étudiant est affiché
      expect(find.text('Nom: Kouamé Alice'), findsOneWidget);
      expect(find.text('Nom: Koffi Bob'), findsOneWidget);
      expect(find.text('Nom: Gnawa Charlie'), findsOneWidget);
      expect(find.text('Nom: Johnson David'), findsOneWidget);
      expect(find.text('Nom: Comoe Eve'), findsOneWidget);

      // Vérifier qu'il y a exactement 10 ListTile
      expect(find.byType(ListTile), findsNWidgets(10));

      print('La liste des étudiants s\'affiche correctement !');
    });

    testWidgets('Affiche les moyennes correctement', (WidgetTester tester) async {
      // Build de l'application
      await tester.pumpWidget(MonApplication());

      print('Début du test d\'affichage des moyennes !');

      // Vérifier que les moyennes affiches (Ex: 17,25 et 16,5)
      expect(find.text('Moyenne: 17.25'), findsOneWidget);
      expect(find.text('Moyenne: 16.5'), findsOneWidget);

      print('Les moyennes s\'affichent correctement !');
    });

    testWidgets('Le bouton de calcul est présent', (WidgetTester tester) async {
      // Build de l'application
      await tester.pumpWidget(MonApplication());

      print('Début du test de présence du bouton de calcul !');

      // Vérifier que le titre est présent
      expect(find.text('Calculer la moyenne de la classe'), findsOneWidget);
      expect(find.byType(ElevatedButton), findsOneWidget);

      print('Le bouton de calcul est bien présent !');
    });

    // Test du défilement de la liste
    testWidgets('La liste peut défiler correctement', 
        (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      print('Début du test de défilement de la liste des étudiants !');

      // Trouve le dernier étudiant (qui peut être hors écran)
      final lastStudentFinder = find.text('Nom: Kablan Michelle');
      
      // Si pas visible, fait défiler jusqu'à le voir
      await tester.scrollUntilVisible(
        lastStudentFinder,
        100.0,
        scrollable: find.byType(Scrollable).first,
      );

      // Vérifie qu'il est maintenant visible
      expect(lastStudentFinder, findsOneWidget);

      print('La liste des étudiants defile correctement !');
    });

    // Test du bouton de calcul de moyenne
    testWidgets('Le bouton de calcul de moyenne fonctionne', 
        (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      print('Début du test de fonctionnement du bouton de calcul !');

      // Trouve et appuie sur le bouton
      final buttonFinder = find.text('Calculer la moyenne de la classe');
      await tester.tap(buttonFinder);
      
      // Attend que le dialog s'affiche
      await tester.pumpAndSettle();

      // Vérifie que le dialog s'affiche
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Moyenne des étudiants'), findsOneWidget);
      
      // Vérifie que la moyenne calculée est affichée
      expect(find.textContaining('La moyenne des étudiants est :'), findsOneWidget);

      print('Le bouton de calcul fonctionne correctement !');
    });

    // Test de fermeture du dialog de moyenne
    testWidgets('Le dialog de moyenne se ferme correctement', 
        (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      print('Début du test de fermeture de l\'AlertDialog !');

      // Ouvre le dialog
      await tester.tap(find.text('Calculer la moyenne de la classe'));
      await tester.pumpAndSettle();

      // Vérifie que le dialog est ouvert
      expect(find.byType(AlertDialog), findsOneWidget);

      // Appuie sur le bouton OK
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      // Vérifie que le dialog est fermé
      expect(find.byType(AlertDialog), findsNothing);

      print('L\'AlertDialog se ferme correctement !');
    });

    // Test de la navigation vers la page de détails
    testWidgets('Navigation vers la page de détails fonctionne', 
        (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      print('Début du test de fonctionnement de la navigation vers la page détails !');

      // Tape sur le premier étudiant
      await tester.tap(find.text('Nom: Kouamé Alice'));
      await tester.pumpAndSettle();

      // Vérifie qu'on est sur la page de détails
      expect(find.text('Détails de l\'étudiant'), findsOneWidget);
      expect(find.byType(DetailPage), findsOneWidget);

      print('La navigation vers la page détails fonctionne correctement !');
    });

    // Vérifie la présence des CircleAvatar avec les initiales
    testWidgets('Les avatars avec initial sont affichés', 
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(800, 2000));
      await tester.pumpWidget(const MonApplication());

      print('Début du test d\'affcihe des avatars avec initial !');

      // Vérifie la présence des CircleAvatar
      expect(find.byType(CircleAvatar), findsWidgets);
      
      // Vérifie quelques initiales spécifiques
      expect(find.text('KB'), findsOneWidget); // Koffi Bob
      expect(find.text('CE'), findsOneWidget); // Comoe Eve
      expect(find.text('KM'), findsOneWidget); // Kablan Michelle

      print('Les avatars s\'affiche correctement !');


      print('🎉 Scénario complet réussi !');
    });
  });
}
