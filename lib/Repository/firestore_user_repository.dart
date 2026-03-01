import 'package:app_mvvm_ingc_esmt/Repository/user_Repository.dart';
import 'package:app_mvvm_ingc_esmt/models/user_model.dart';

class FirestoreUserRepository implements UserRepository {
  @override
  Future<UserModel> daleteUser(int identifiant) {
    // TODO: implement daleteUser
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() {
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
