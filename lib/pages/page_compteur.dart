import 'package:app_api_rest_boutique/components/end_drawer_perso.dart';
import 'package:flutter/material.dart';

// classes des statefull widget -> classe principale et classe d'etat

//classe principale
class PageCompteur extends StatefulWidget{
  const PageCompteur({super.key});
  @override
  State<PageCompteur> createState() => _PageCompteurState();
}


//classe d'etat de la classe principale, construction ici
class _PageCompteurState extends State<PageCompteur> {
  int _compteur = 0; // on deplace la variable ici avec le statefulwidget
  @override
  Widget build (BuildContext context){
    //int _compteur = 0; //_variable -> variable private, accessible que dans cette methode
    return //SafeArea( //le widget SafeArea limite les espaces entres les boutons de l'ecran et les elements du haut et du bas de l'application
     // top: true, //bare d'etat du haut du smartphone
     // bottom: true, //bare des boutons
      //child: 
      Scaffold(
        // backgroundColor: Theme.of(context).colorScheme.primary,
        endDrawer: EndDrawerPerso(),
        appBar: AppBar(
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor, 
          //propriete appBarTheme et son backgroundColor definis dans theme_perso.dart
          foregroundColor:  Theme.of(context).appBarTheme.foregroundColor,
          //propriete appBarTheme et son foregroundColor definis dans theme_perso.dart
      
          title: Text("Page compteur"), //page de base qui s'affiche
        ),
      
        body: Center(
          child: SafeArea(
            bottom: true, // safe area au niveau de scaffold ou au niveau du container
            child: Container( 
              margin: EdgeInsets.all(8),
              width: MediaQuery.of(context).size.width, //permet de definir la taille de l'ecran -> responsivite
              decoration: BoxDecoration(
                border: Border.all(
                  color: Theme.of(context).colorScheme.primary,
                  width: 3,
                ),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max, // .max seulement si la colonne n'est pas scrollable, .min oui
                children: [
                  Text("Valeur : ",style: Theme.of(context).textTheme.titleLarge),
                  Text("$_compteur", style: Theme.of(context).textTheme.titleMedium),
                  Text("Cliquer sur le bouton du bas pour incrementer le compteur",
                         textAlign: TextAlign.center,
                         style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: (){
           // print("Vous avez clique sur le bouton"); // instruction dans methode -> terminer par ;
           //fonction qui prend en parametres une autre fonction 
           setState(() {
             //methode de reconstruction de l'app, rappelle la methode build
              _compteur++;
           });
             print("La valeur du compteur est : $_compteur");
          },
          child: const Icon(Icons.add),
        ),
      );
    // );

    //le stateless widget ne reconstruit pas la page avec les variables -> consequence : l'incrementation ne s'affiche pas sur le frontEND
    // il faut donc utiliser un statefull widget, dans son utilisation on doit rappeler le build 
  }
}