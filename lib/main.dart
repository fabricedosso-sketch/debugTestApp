import 'package:flutter/material.dart';

void main() {
  runApp(const MonApplication());
}

class Etudiant {
  final String nom;
  final String prenom;
  final double moyenne;

  Etudiant({
    required this.nom,
    required this.prenom, 
    required this.moyenne});
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PageAcceuil(),
      routes: {
        '/details': (context) => DetailPage(),
      },
    );
  }
}

class PageAcceuil extends StatelessWidget {
  final List<Etudiant> etudiants = [
    Etudiant(nom:'Kouamé', prenom:'Alice', moyenne: 17.25),
    Etudiant(nom:'Koffi', prenom:'Bob', moyenne: 16.5),
    Etudiant(nom:'Gnawa', prenom:'Charlie', moyenne: 10.75),
    Etudiant(nom:'Johnson', prenom:'David', moyenne: 12.75),
    Etudiant(nom:'Comoe', prenom:'Eve', moyenne: 13.5),
    Etudiant(nom:'Dosso', prenom:'Clement', moyenne: 14.0),
    Etudiant(nom:'Konate', prenom:'Abdoul', moyenne: 18.0),
    Etudiant(nom:'Bakayoko', prenom:'Karim', moyenne: 17.5),
    Etudiant(nom:'Yeo', prenom:'Yasmine', moyenne: 14.0),
    Etudiant(nom:'Kablan', prenom:'Michelle', moyenne: 18.5),
  ];

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          'Liste des étudiants',
          style: TextStyle(
            color: Colors.white
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        // Ajout d'un widget column qui était manquant  pour résoudre le problème au lancement 
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
          Text(
            'Liste des étudiants et de leurs moyennes :',
            style: TextStyle(fontSize: 18),
          ),
          SizedBox(height: 16.0),
          Expanded(
            child: ListView.builder(
              itemCount: etudiants.length,
              itemBuilder: (context, index) {
                final etudiant = etudiants[index];
                return Container(
                  margin: EdgeInsets.only(
                    bottom: 16.0
                    ),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius:BorderRadius.circular(10.0),
                  ),
                  child: ListTile(
                     leading: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.blue,
                      child: Text(
                         '${etudiant.nom[0]}${etudiant.prenom[0]}'.toUpperCase(),
                         style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white
                         ),
                      ),
                     ),
                    title: Text(
                      'Nom: ${etudiant.nom} ${etudiant.prenom}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold
                      ),
                    ),
                    subtitle: Text(
                      'Moyenne: ${etudiant.moyenne}'
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios
                    ),
                    onTap: () {
                      Navigator.pushNamed(
                        context, 
                        '/details',
                        arguments: etudiant,
                      );
                    },
                  ),
                );
              }
            )
          ),
          ElevatedButton( 
            onPressed: () {
              // Le bouton fonctionne car les erreurs de la fonction appelé lors du clique a été résolu
              final average = calculateMoyenne(etudiants);
              moyenneAlertDialog(context, average); //Affiche l'alerte
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)
              )
            ),
            child: Text(
              'Calculer la moyenne de la classe',
              style: TextStyle(
                fontSize: 18.0
              ),
            ),
          )
        ],
        ),
      ),
    );
  }
}

double calculateMoyenne(List<Etudiant> etudiants) {
  double total = 0.0;
  print('Début du calcul, total initial: $total'); // Pour voir dans la console l'initialisation du calcul

  for (var etudiant in etudiants) {
    print('Ajout de ${etudiant.moyenne} pour ${etudiant.nom} ${etudiant.prenom}'); // Pour voir si l'ajout des notes de chaque étudiants se deroule bien
    total += etudiant.moyenne;
    print('Total actuel: $total'); // Pour voir si le total après ajout de la note de chaque
  }

  final moyenne = total / etudiants.length;
  print('Moyenne finale: $moyenne');
  return moyenne;
}

void moyenneAlertDialog(BuildContext context, double average) {
  showDialog(
    context: context, 
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Moyenne des étudiants'),
        content: Text('La moyenne des étudiants est : $average'),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            }, 
            child: Text('OK')
          ),
        ],
      );
    }
  );
}

class DetailPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    final etudiant = ModalRoute.of(context)!.settings.arguments as Etudiant;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        iconTheme: IconThemeData(
          color: Colors.white
        ),
        title: Text(
          'Détails de l\'étudiant',
          style: TextStyle(
            color: Colors.white
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            CircleAvatar(
                      radius: 70,
                      backgroundColor: Colors.blue,
                      child: Icon(
                        Icons.person,
                        size: 80,
                        color: Colors.white,
                      ),
                     ),
            SizedBox(height: 50),
            Text(
              'Nom de l\'étudiant : ${etudiant.nom} ${etudiant.prenom}',
              style: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold
              ),
            ),
            Text(
              'Moyenne : ${etudiant.moyenne}',
              style: TextStyle(
                fontSize: 24.0,
              ),
            )
          ],
        ),
      ),
    );
  }
}
