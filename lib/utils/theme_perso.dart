import 'package:flutter/material.dart';

abstract class ThemePerso {
  //abstraite car on ne veut pas instancier la classe
  static final modeClair = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      //CHOIX PERSONNEL DES COULEURS - couleur palette pastel
      seedColor: const Color.fromARGB(255, 255, 231, 201), 
      primary: const Color.fromARGB(255, 195, 166, 255), 
      secondary: const Color.fromARGB(255, 255, 193, 217),
      tertiary: const Color.fromARGB(255, 190, 231, 232), 
      error: const Color.fromARGB(255, 255, 138, 128),
    ),
    useMaterial3: true, // permet d'utiliser les couleurs dispo de la nouvelle version
    
    //couleur de Appbar pour toutes les pages
    appBarTheme: AppBarTheme(
      backgroundColor: Color.fromARGB(255, 255, 193, 217),
      foregroundColor: Color.fromARGB(255, 74, 44, 42),
      centerTitle: true, // titre au centre par defaut
    ),

    //style pour les textes
    textTheme: TextTheme(
      // titres large, moyen et petit etc...
      titleLarge: TextStyle(
        color: Colors.black,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(
        color: Colors.black,
        fontSize: 19,
        fontWeight: FontWeight.bold,
      ),
      titleSmall: TextStyle(
        color: Colors.black,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),

      //Grands titres de section
      headlineLarge: TextStyle(
        color: Colors.black,
        fontSize: 26,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: Colors.black,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      headlineSmall: TextStyle(
        color: Colors.black,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),

      // mise en forme du corps d'une page, pour descriptions
      bodyLarge: TextStyle(
        color: Colors.black,
        fontSize: 17,
        fontWeight: FontWeight.normal,
      ),
      bodyMedium: TextStyle(
        color: Colors.black,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      bodySmall: TextStyle(
        color: Colors.black,
        fontSize: 15,
        fontWeight: FontWeight.normal,
      ),
      //choix personnel : la taille des textes est decroissante selon l'importance du texte
      
    ),
  ); // on definit les elements du mode clair ici

  static final modeSombre = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      //CHOIX PERSONNEL DES COULEURS - couleur palette pastel
      seedColor: const Color.fromARGB(255, 58, 45, 79),   
      primary: const Color.fromARGB(255, 214, 198, 255), 
      secondary: const Color.fromARGB(255, 191, 166, 224),
      tertiary: const Color.fromARGB(255, 159, 201, 216), 
      error: const Color.fromARGB(255, 255, 138, 128),
     ),
    useMaterial3: true, // permet d'utiliser les couleurs dispo de la nouvelle version
    
    //couleur de Appbar pour toutes les pages
    appBarTheme: AppBarTheme(
     backgroundColor: Color.fromARGB(255, 43, 31, 58),
     foregroundColor: Color.fromARGB(255, 245, 236, 255),
      centerTitle: true, // titre au centre par defaut
    ),

    //style pour les textes
    textTheme: TextTheme(
      // titres large, moyen et petit etc...
      titleLarge: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(
        color: Colors.white,
        fontSize: 19,
        fontWeight: FontWeight.bold,
      ),
      titleSmall: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),

      //Grands titres de section
      headlineLarge: TextStyle(
        color: Colors.white,
        fontSize: 26,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      headlineSmall: TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),

      // mise en forme du corps d'une page, pour descriptions
      bodyLarge: TextStyle(
        color: Colors.white,
        fontSize: 17,
        fontWeight: FontWeight.normal,
      ),
      bodyMedium: TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      bodySmall: TextStyle(
        color: Colors.white,
        fontSize: 15,
        fontWeight: FontWeight.normal,
      ),
      //choix personnel : la taille des textes est decroissante selon l'importance du texte
      
    ),
  ); // on definit les elements du mode sombre ici
}