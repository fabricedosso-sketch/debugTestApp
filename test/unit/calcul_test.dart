// Package pour faire les tests unitaires
import 'package:flutter_test/flutter_test.dart';

import 'package:debug_test_app/main.dart';

void main() {
  group('Tests de la fonction calculateMoyenne', () {

    // Test sur les étudiants de la classe
    test('Calcul correct avec les étudiants', () {
      // Les données pour tester de calcul
      final List<Etudiant> etudiants = [
        Etudiant(nom:'Kouamé', prenom:'Alice', moyenne: 17.25),
        Etudiant(nom:'Koffi', prenom:'Bob', moyenne: 16.5),
        Etudiant(nom:'Gnawa', prenom:'Charlie', moyenne: 10.75),
        Etudiant(nom:'Johnson', prenom:'David', moyenne: 12.75),
        Etudiant(nom:'Comoe', prenom:'Eve', moyenne: 13.5),
        Etudiant(nom:'Dosso', prenom:'Clement', moyenne: 11.25),
        Etudiant(nom:'Konate', prenom:'Abdoul', moyenne: 18.0),
        Etudiant(nom:'Bakayoko', prenom:'Karim', moyenne: 17.5),
        Etudiant(nom:'Yeo', prenom:'Yasmine', moyenne: 14.0),
        Etudiant(nom:'Kablan', prenom:'Michelle', moyenne: 18.5),
      ];

      // Execution de la fonction de calcul
      final resultat = calculateMoyenne(etudiants);

      // Vérifier le résultat après l'action de la fonction de calcul
      // 15,0 car le cumul diviser par le nombre d'étudiant donne ce chiffre et 0.01 car c'est la moyenne la plus basse pouvant être obtenu.
      expect(resultat, closeTo(15.0, 0.01));
    });
    

    // Test pour un seul étudiant  
    test('Calcul avec un seul étudiant', () {
      final etudiants = [
        Etudiant(nom: 'Testnom', prenom: 'Textprenom', moyenne: 18.0, ),
      ];
      
      final resultat = calculateMoyenne(etudiants);

      // Vérifier le résultat après l'action de la fonction de calcul
      // Pour 1 étudiant, le résultat est toujours égal à sa moyenne d'où le 15.0 et l'élément equals
      expect(resultat, equals(18.0));
    });
    

    // Test quand tous les étudiants de la classe ont 20/20 
    test('Calcul avec des moyennes à 20', () {
      final etudiants = [
        Etudiant(nom: 'nomGénie1', prenom: 'prenomGénie1', moyenne: 20.0),
        Etudiant(nom: 'nomGénie2', prenom: 'prenomGénie2', moyenne: 20.0),
      ];
      
      final resultat = calculateMoyenne(etudiants);
      // Vérifier le résultat après l'action de la fonction de calcul
      // Pour des étudiants ayant toujours la note maximale par exemple ici 20/20, le résultat est toujours égal à la moyenne d'un étudiant peu importe le nombre d'étudiant d'où le 20.0 et l'élément equals
      expect(resultat, equals(20.0));

    });
    

    // Test qaund tous les étudiants de la classe sont absents 
    test('Calcul avec des moyennes à 0', () {
      final etudiants = [
        Etudiant(nom: 'nomAbsent1', prenom: 'prenomAbsent1', moyenne: 0.0),
        Etudiant(nom: 'nomAbsent2', prenom: 'prenomAbsent2', moyenne: 0.0),
      ];
      
      final resultat = calculateMoyenne(etudiants);
      // Vérifier le résultat après l'action de la fonction de calcul
      // Pour des étudiants sans note, le résultat est toujours égal à 0 d'où le 0.0 et l'élément equals
      expect(resultat, equals(0.0));
    });

  });
}