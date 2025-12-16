import 'package:app_api_rest_boutique/pages/page_accueil.dart';
import 'package:app_api_rest_boutique/utils/app_constantes.dart';
import 'package:app_api_rest_boutique/utils/routeur.dart';
import 'package:app_api_rest_boutique/utils/theme_perso.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MonAppli());
}

class MonAppli extends StatelessWidget{
  const MonAppli({super.key});

  @override
  Widget build (BuildContext){
    return MaterialApp(
      title: AppConstantes.nomDeApplication,
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system, // theme par defaut du systeme d'exploitation
      // il faudra definir les couleurs des elements pour chaque theme
      theme: ThemePerso.modeClair, // l'attribut "theme" pour mode clair
      darkTheme: ThemePerso.modeSombre, // l'attribut "theme" pour mode sombre
      //nomClasse.nomAttribut donc variable statique, on ne cree pas d'instance
      initialRoute: Routeur.routeInitiale,
      onUnknownRoute: (settings) => MaterialPageRoute(
        builder: (context) => const PageAccueil(),
        ),
      routes: Routeur.routes, // il faut toujours rappeler les routes dans MaterialApp()
    );
  }
}

/**
  * Commandes pour publier sur github
    git init
    git add .
    git commit -m "first commit" // first commit -> commentaire
    git branch -M main
    git remote add origin https://github.com/marcelle4/app_ingc1-flutter-dart-ingc2-esmt.git
    git push -u origin main
  */