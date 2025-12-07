 
 import 'package:flutter/material.dart';

 class PageProfil extends StatelessWidget {
   const PageProfil({super.key});
 
   @override
   Widget build(BuildContext context) {
                 Navigator.pushNamed(context, "/profil");
   

    
     return Scaffold(
       appBar: AppBar(
         title: const Text("Page de Profil"),
       ),
       body: const Center(
         child: Text("Ceci est la page de profil"),
       ),
     );
   }
 }

 