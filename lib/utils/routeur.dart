import 'package:app_api_rest_boutique/pages/page_accueil.dart';
import 'package:app_api_rest_boutique/pages/page_compteur.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  static const String routeInitiale = '/page-compteur'; //definition des routes avec - recommande
  static final Map<String, WidgetBuilder> routes = {
     routeInitiale: (context) => const PageCompteur(),
    // routeInitiale stocke /page-compteur donc on peut la rappeler 
    '/page-accueil': (context) => const PageAccueil(),
  };
}
