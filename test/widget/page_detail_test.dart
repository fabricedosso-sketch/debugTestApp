import 'package:flutter/material.dart';

// Package pour faire les tests
import 'package:flutter_test/flutter_test.dart';

import 'package:debug_test_app/main.dart';


void main() {
  group('Tests du widget DetailPage', () {
    // Vérifie que la page de détails affiche les bonnes informations
    testWidgets('La page de détails affiche les informations de l\'étudiant', 
        (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      print('Début du test de vérification des infos de la page détails !');

      // Navigue vers la page de détails
      await tester.tap(find.text('Nom: Kouamé Alice'));
      await tester.pumpAndSettle();

      // Vérifie le titre de l'AppBar
      expect(find.text('Détails de l\'étudiant'), findsOneWidget);
      
      // Vérifie que le nom complet est affiché
      expect(find.text('Nom de l\'étudiant : Kouamé Alice'), findsOneWidget);
      
      // Vérifie que la moyenne est affichée
      expect(find.text('Moyenne : 17.25'), findsOneWidget);

      print('La page s\'affiche correctement !');
    });

    // Vérifie la présence de l'avatar sur la page de détails
    testWidgets('L\'avatar est affiché sur la page de détails', 
        (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      print('Début du test d\'affichage de l\'avatar de la page détails !');

      // Navigue vers la page de détails
      await tester.tap(find.text('Nom: Koffi Bob'));
      await tester.pumpAndSettle();

      // Vérifie la présence du CircleAvatar
      expect(find.byType(CircleAvatar), findsOneWidget);
      
      // Vérifie la présence de l'icône personne
      expect(find.byIcon(Icons.person), findsOneWidget);

      print('L\'avatar s\'affiche correctement !');
    });

    // Test du bouton retour
    testWidgets('Le bouton retour fonctionne correctement', 
        (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      print('Début du test de fonctionnement du bouton retour !');

      // Navigue vers la page de détails
      await tester.tap(find.text('Nom: Gnawa Charlie'));
      await tester.pumpAndSettle();

      // Vérifie qu'on est sur la page de détails
      expect(find.text('Détails de l\'étudiant'), findsOneWidget);

      // Appuie sur le bouton retour
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();

      // Vérifie qu'on est revenu sur la page d'accueil
      expect(find.text('Liste des étudiants'), findsOneWidget);
      expect(find.byType(PageAcceuil), findsOneWidget);

      print('Le bouton retour fonctionne correctement !');
    });

    // Test avec différents étudiants
    testWidgets('La page de détails affiche les bonnes infos pour chaque étudiant', 
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(800, 2000));
      await tester.pumpWidget(const MonApplication());

      print('Début du test d\'affichage des données de la page !');

      // Test avec le premier étudiant
      await tester.tap(find.text('Nom: Konate Abdoul'));
      await tester.pumpAndSettle();
      expect(find.text('Nom de l\'étudiant : Konate Abdoul'), findsOneWidget);
      expect(find.text('Moyenne : 18.0'), findsOneWidget);

      // Retour à l'accueil
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();

      // Test avec un autre étudiant
      await tester.tap(find.text('Nom: Yeo Yasmine'));
      await tester.pumpAndSettle();
      expect(find.text('Nom de l\'étudiant : Yeo Yasmine'), findsOneWidget);
      expect(find.text('Moyenne : 14.0'), findsOneWidget);

      print('La page de détails affiche toutes les données correctement !');


      print('🎉 Scénario complet réussi !');
    });
  });
}