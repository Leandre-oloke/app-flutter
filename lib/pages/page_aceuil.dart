

import 'package:flutter/material.dart';

class PageAceuil() extends StatelessWidget {
  const PageAceuil(){super.key});




@override
//AppBar : barre en haut de l'application
//Scaffold : structure de base d'une page
// le Hot Reload permet de recharger l'application sans perdre son état
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(//permet de décorer le header
                color: Colors.blue,
              ),
              child: Text('Menu Latéral'
              
              , style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            ListTile(//permet de créer un élément de liste
              leading: Icon(Icons.home),
              title: const Text('Accueil', style: TextStyle(color: Colors.blue)),
              onTap: () {
                Navigator.pushNamed(context, "/aceuil");
              },
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: const Text('Profil', trailing: Icon(Icons.chevron_right)),
              onTap: () {
                Navigator.pushNamed(context, "/profil");
              },
            ),
          ],
        ),
      ) ,//menu latéral
      appBar:AppBar(
        backgroundColor: Colors.fromARGB(255, 1, 82, 4),
        foregroundColor: Colors.white,
        title:const Text( " App INGC ESMT"),//titre de la page 
        centerTitle: true,
       // leading: Icon(Icons.person),//icône à gauche de la barre
       leading: Icon(Icons.person),
       tooltip: 'Profil',//texte d'aide
        onPressed: () {
            //Instructions pour naviguer vers la page de profil
            print("Page de profil ici");
            Navigator.pushNamed(context, "/profil");//naviguer vers la page de profil
          },
        actions: [ 
          IconButton(
            icon: const Icon(Icons.search),//icône de recherche
            tooltip: 'Rechercher',//texte d'aide
            onPressed: () {
                //Instructions pour naviguer vers la page de recherche
              print("Page de recherche ici");
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Paramètres',
            onPressed: () {
              //Instructions pour naviguer vers la page des paramètres
              print("Page des paramètres ici");
            },
          ),
        ],
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,//centrer verticalement
          crossAxisAlignment: CrossAxisAlignment.center,//centrer horizontalement
          mainAxisSize: MainAxisSize.max,//prendre toute la place disponible
          children: [
            Text("Bienvenu !!"),
            Text("ceci est une page d'aceuil")
          ],
        ) 


        ),
      ),
  }