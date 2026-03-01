import 'dart:convert';

import 'package:app_mvvm_ingc_esmt/Repository/user_Repository.dart';
import 'package:app_mvvm_ingc_esmt/dto/user_dto.dart';
import 'package:app_mvvm_ingc_esmt/models/user_model.dart';
import 'package:http/http.dart' as http;

class ApiUseRepository implements UserRepository {
  static const String _baseUrl = "https://jsonplaceholder.typicode.com";
  @override
  Future<UserModel> daleteUser(int identifiant) {
    // TODO: implement daleteUser
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() async {
    List<UserModel> users = [];
    try {
      final response = await http.get(Uri.parse("$_baseUrl/users"));
      if (response.statusCode == 200) {
        print(response.body);
        final resultat = jsonDecode(response.body);
        List<Map<String, dynamic>> contenu = List<Map<String, dynamic>>.from(
          resultat,
        );
        users = contenu.map((utilisateurEncours) {
          UserDto dto = UserDto.fromJson(utilisateurEncours);

          UserModel user = UserModel(
            identifiant: dto.id,
            prenomNom: dto.name,
            nomUtilisateur: dto.username,
            emailUtilisateur: dto.email,
          );
          return user;
        }).toList();
      } else {
        throw Exception("Erreur chargement d'utilisateurs");
      }
    } catch (e) {
      print("Erreur de chargement");
      rethrow;
    }
    return users;
    // TODO: implement fetchAllUsers
    throw UnimplementedError();
  }

  @override
  UserModel fetchUser(int identifiant) {
    // TODO: implement fetchUser
    throw UnimplementedError();
  }

  @override
  Future<UserModel> updateUser(UserModel user) {
    // TODO: implement updateUser
    throw UnimplementedError();
  }
}
