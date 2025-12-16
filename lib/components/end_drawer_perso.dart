import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class EndDrawerPerso extends StatefulWidget{
  const EndDrawerPerso({super.key});
  @override
  State<EndDrawerPerso> createState() => _EndDrawerPersoState();
}


//classe d'etat de la classe principale, construction ici
class _EndDrawerPersoState extends State<EndDrawerPerso> {
  @override
  Widget build (BuildContext context){
    return Drawer(
      child: ListView(
        children: [
          SizedBox(
            height: 120,
            child: DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: Text('Menu'),),
          ),
          ListTile(
            leading: Icon(Icons.home),
            tileColor: Theme.of(context).colorScheme.secondary,
            title: Text('Accueil'),
            onTap: (){
                Navigator.pushNamedAndRemoveUntil(
                  context, 
                  "/page-accueil", 
                  (predicate)=> false, //supprime tout le Route Stack derriere, pas de retour en arriere
                          // => predicate.settings.name == "/profil" -> a partir de la page de profil on a un retour en arriere possible 
                  ); 
              },
          ),
          Divider(
            color:Theme.of(context).colorScheme.tertiary ,
            thickness: 2, // taille du divider
            ),
          ListTile(
            leading: Icon(Icons.countertops),
            tileColor: Theme.of(context).colorScheme.secondary,
            title: Text('Compteur'),
            onTap: (){
                Navigator.pushNamedAndRemoveUntil(
                  context, 
                  "/page-compteur", 
                  (predicate)=> false, //supprime tout le Route Stack derriere, pas de retour en arriere
                          // => predicate.settings.name == "/profil" -> a partir de la page de profil on a un retour en arriere possible 
                  ); 
              },
          ),
          ListTile(
            leading: Icon(Icons.person),
            tileColor: Theme.of(context).colorScheme.secondary,
            title: Text('Details profil'),
            onTap: (){
                Navigator.pushNamedAndRemoveUntil(
                  context, 
                  "/page-details-profil", 
                  (predicate)=> false, //supprime tout le Route Stack derriere, pas de retour en arriere
                          // => predicate.settings.name == "/profil" -> a partir de la page de profil on a un retour en arriere possible 
                  ); 
              },
          ),
          ListTile(
            leading: Icon(Icons.shopping_bag),
            tileColor: Theme.of(context).colorScheme.secondary,
            title: Text('Boutique'),
            onTap: (){
                Navigator.pushNamedAndRemoveUntil(
                  context, 
                  "/page-boutique", 
                  (predicate)=> false, //supprime tout le Route Stack derriere, pas de retour en arriere
                          // => predicate.settings.name == "/profil" -> a partir de la page de profil on a un retour en arriere possible 
                  ); 
              },
          ),
          
        ],
      )
    );
  }}