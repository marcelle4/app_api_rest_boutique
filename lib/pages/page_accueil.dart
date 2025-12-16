import 'dart:convert';

import 'package:app_api_rest_boutique/components/end_drawer_perso.dart';
import 'package:app_api_rest_boutique/services/api_services.dart';
import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget{
  const PageAccueil({super.key});
  @override
  State<PageAccueil> createState() => _PageAccueilState();
}


//classe d'etat de la classe principale, construction ici
class _PageAccueilState extends State<PageAccueil> {
  //on declare toutes les variables internes ici
  List <Map<String,dynamic>> data = [];
  bool _isloading = false; // variable de chargement en cours 
  
  @override
  //Methode fondamentale en statefullWidget
  void initState(){
    //lancer une seule fois lorsque la page se charge, permet d'initialiser le comportement de la page
    super.initState();
    ApiServices apiServices = ApiServices(); // on instancie le singleton (pattern singleton donc on peux instancier UNE SEULE FOIS)
    //on appelle l'API ici pour recuperer les valeurs, appels asynchrones avec "awaits" ou avec ""
    //final results = await apiServices.getData("https://jsonplaceholder.typicode.com/users");
    
    _isloading = true; // on fais le chargement avant l'appel
    apiServices.getData("https://jsonplaceholder.typicode.com/users").then((result){
      //une fois que la promesse est resolue, l'action 
      print(jsonEncode(result)); // affichage dans la console // jsonEncode pour affichage sous forme de chaine de caracteres 
      setState(() {
         _isloading = false;
        //pour convertir en list map string dynamic
        data = List<Map<String, dynamic>>.from(result);
      });  
    });
  }

  @override
  Widget build (BuildContext context){
    return Scaffold(
        // backgroundColor: Theme.of(context).colorScheme.primary,
        endDrawer: EndDrawerPerso(),
        appBar: AppBar(
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor, 
          //propriete appBarTheme et son backgroundColor definis dans theme_perso.dart
          foregroundColor:  Theme.of(context).appBarTheme.foregroundColor,
          //propriete appBarTheme et son foregroundColor definis dans theme_perso.dart
      
          title: Text("Page Accueil"),
          ),
          body: Center(
            child: SafeArea(
              bottom: true,
              child: Container(
                margin: EdgeInsets.all(10),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary,
                    width: 3,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                 child:  _isloading 
                 ? CircularProgressIndicator() : ( ( data.length>0 )  
                 ? ListView.separated( 
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage:
                          NetworkImage("https://i.pravatar.cc/150?img=${data[index]["id"]}"),// url de l'api permettant de recuperer des images aleatoires d'utilisateur
                          radius: 60, //augmenter la taille de l'image
                      ), //image en cercle
                      title: Text(data[index]["name"]),
                      subtitle: Text(data[index]["email"]),
                    ); // retourne ce qu'on veut afficher des informations des personnes par index, jusqu'a fin de la liste
                  }, 
                  separatorBuilder: (context,index) { 
                    return Divider(
                      color: Theme.of(context).colorScheme.tertiary,
                      thickness: 4,
                    );
                   }, 
                  itemCount: data.length,
                  //itemCount nombre de donnees que l'on veut afficher

                 ) 
                : 
                 Text("Liste vide!", style: Theme.of(context).textTheme.headlineMedium,)) ,           
                 // data.length de type liste, si vide alors length = 0   
                 //condition?(valeur si vraie) : (valeur si faux) // condition ternaire
              ),
            ),
          ),
    );
  }
}