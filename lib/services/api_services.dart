import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiServices{
  //classe singleton -> une seule instance
  static final ApiServices _singleton = ApiServices._internal();

  ApiServices._internal(); // on vient de creer la methode internal appelee plus haut // constructeur prive

  factory ApiServices() => _singleton; // creation du pattern singleton

  Future<dynamic> getData (String url) async{
  //fonction asynchrone retournant un resultat , est dite qu'elle retour un futur
  // pas asynchrone = dynamic getData = retour dynamique
    try{
      final response = await http.get(Uri.parse(url));
      if(response.statusCode == 200){
        return jsonDecode(response.body);
      }else{
        throw ("Erreur de chargement : code : ${response.statusCode}. Raison: ${response.reasonPhrase}");
        
      }
    } catch (e, StackTrace){
      print("$e ---- $StackTrace");

    }
  
  
  } // la sortie est dynamique et non List Map String dynamic // il faut convertir soit ici soit ou on appelle l'API 
}