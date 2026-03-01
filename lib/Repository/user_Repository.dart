import 'package:app_mvvm_ingc_esmt/models/user_model.dart';

abstract class UserRepository {
  Future<List<UserModel>> fetchAllUsers();
  UserModel fetchUser(int identifiant);
  Future<UserModel> updateUser(UserModel user);
  Future<UserModel> daleteUser(int identifiant);
}
