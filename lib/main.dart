import 'package:flutter/material.dart';// ce package contient toutes les classes
import'./pages/page_aceuil.dart';
import'./pages/page_profil.dart';
import '/pages/page_parametre.dart';


void main() { //pour lancer l'application
  runApp(const MonApplication());
}
// En flutter on a deux types de widgets : StatelessWidget et StatefulWidget
// StatelessWidget : widget qui ne change pas d'état (ex: texte, image)
// StatefulWidget : widget qui change d'état (ex: bouton, champ de texte)

class MonApplication() extends StatelessWidget {
  const MonApplication(){super.key});

  
  @override
  Widget build(BuildContext context) {
    //MaterialApp : permet de definir tous les paramètres globaux de l'application
    //c'est le widget racine de l'application
    return MaterialApp(
      title: " Première Application", //titre globale de l'application
      home:  PageAceuil(), //page d'accueil de l'application
      routes: {
        "/aceuil": (context)  => PageAceuil(),//route vers la page d'accueil
        "/profil": (context)   => PageProfil(),//route vers la page de profil
        "parametre": (context)   => PageParametre(),//route vers la page de paramètre

      },
      onUnknownRoute: (context)   => MaterialPageRoute(
        builder: (context)  => PageAceuil(),
      
    );//MaterialApp
  }
}


