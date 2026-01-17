import 'package:flutter/material.dart';

// Package pour faire les tests 
import 'package:flutter_test/flutter_test.dart';

// Package pour faire les tests d'integraion
import 'package:integration_test/integration_test.dart';

import 'package:debug_test_app/main.dart';

void main() {
  // Cette ligne est nécessaire pour les tests d'intégration
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  
  group('Tests d\'intégration complets', () {
    
    testWidgets('Scénario utilisateur complet', (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(800, 2000));
      // Lancer l'application
      await tester.pumpWidget(MonApplication());

      print('Début du scénario complet utilisateur !');
      
      // 1. VÉRIFIER LA PAGE D'ACCUEIL
      print('Étape 1 : Vérification de la page d\'accueil');
      expect(find.text('Liste des étudiants'), findsOneWidget);
      expect(find.byType(ListTile), findsNWidgets(10));
      print('Page d\'accueil OK');
      
      // 2. CALCULER LA MOYENNE
      print('Étape 2 : Calcul de la moyenne'); 
      final boutonMoyenne = find.text('Calculer la moyenne de la classe');

      // S'assurer que le bouton est visible
      await tester.ensureVisible(boutonMoyenne);
      await tester.pumpAndSettle();

      // Cliquer sur le bouton 
      await tester.tap(boutonMoyenne);
      await tester.pumpAndSettle();
      
      // Vérifier que le dialog est affiché
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Moyenne des étudiants'), findsOneWidget);
      print('Dialog de moyenne affiché');

      // 3. FERMER LE DIALOG
      print('Étape 3 : Fermeture du dialog');
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      
      // Vérifier que le dialog est fermé
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Liste des étudiants'), findsOneWidget);
      print('Dialog fermé');
      
      // 4. NAVIGUER VERS LES DÉTAILS D'UN ÉTUDIANT (EX: KOUAME ALICE)
      print('Étape 4 : Navigation vers détails (Kouamé)');

      await tester.tap(find.text('Nom: Kouamé Alice'));
      await tester.pumpAndSettle();
      expect(find.text('Nom de l\'étudiant : Kouamé Alice'), findsOneWidget);
      expect(find.text('Moyenne : 17.25'), findsOneWidget);

      // 5. RETOURNER À LA PAGE D'ACCUEIL
      print('Étape 5 : Retour à la page d\'accueil');
      await tester.pageBack();
      await tester.pumpAndSettle();
      
      expect(find.text('Liste des étudiants'), findsOneWidget);
      expect(find.byType(ListTile), findsNWidgets(10));
      print('Retour à l\'accueil OK');

      // 6. TESTER UN AUTRE ÉTUDIANT (KABLAN MICHELLE)
      print('Étape 6 : Navigation vers détails (Michelle)');
      
      await tester.tap(find.text('Nom: Kablan Michelle'));
      await tester.pumpAndSettle();
      expect(find.text('Nom de l\'étudiant : Kablan Michelle'), findsOneWidget);
      expect(find.text('Moyenne : 18.5'), findsOneWidget);

      print('🎉 Scénario complet réussi !');
    });
    
    // Test supplémentaire : Vérifier tous les étudiants
    testWidgets('Navigation vers tous les étudiants', (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(800, 2000));
      await tester.pumpWidget(MonApplication());
      await tester.pumpAndSettle();
      
      print('\nDébut du test de navigation pour tous les étudiants');
      
      final etudiants = [
        {'nom': 'Kouamé Alice', 'moyenne': '17.25'},
        {'nom': 'Koffi Bob', 'moyenne': '16.5'},
        {'nom': 'Gnawa Charlie', 'moyenne': '10.75'},
        {'nom': 'Johnson David', 'moyenne': '12.75'},
        {'nom': 'Comoe Eve', 'moyenne': '13.5'},
        {'nom': 'Dosso Clement', 'moyenne': '14.0'},
        {'nom': 'Konate Abdoul', 'moyenne': '18.0'},
        {'nom': 'Bakayoko Karim', 'moyenne': '17.5'},
        {'nom': 'Yeo Yasmine', 'moyenne': '14.0'},
        {'nom': 'Kablan Michelle', 'moyenne': '18.5'},
      ];
      
      expect(find.text('Liste des étudiants'), findsOneWidget);
      expect(find.byType(ListTile), findsNWidgets(10));
      
      for (int i = 0; i < etudiants.length; i++) {
        final etudiant = etudiants[i];
        final nom = etudiant['nom']!;
        final moyenne = etudiant['moyenne']!;
        
        print('Test ${i + 1}/10 : $nom');
        
        final etudiantWidget = find.text('Nom: $nom');
        await tester.ensureVisible(etudiantWidget);
        await tester.pumpAndSettle();
        await tester.tap(etudiantWidget);
        await tester.pumpAndSettle();
        
        expect(find.text('Détails de l\'étudiant'), findsOneWidget);
        expect(find.text('Nom de l\'étudiant : $nom'), findsOneWidget);
        expect(find.text('Moyenne : $moyenne'), findsOneWidget);
        print('Détails corrects (Moyenne: $moyenne)');
        
        await tester.pageBack();
        await tester.pumpAndSettle();
        
        expect(find.text('Liste des étudiants'), findsOneWidget);
        expect(find.byType(ListTile), findsNWidgets(10));
        print('Retour OK\n');
      }
      
      print('🎉 Navigation testée avec succès pour les 10 étudiants !');


      print('🎉 Fin du test d\'integration de l\'application !');
    });
  });
}