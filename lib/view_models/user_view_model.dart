import 'package:app_mvvm_ingc_esmt/Repository/user_Repository.dart';
import 'package:app_mvvm_ingc_esmt/models/user_model.dart';

class UserViewModel {
  final UserRepository repository;

  UserViewModel(this.repository);

  List<UserModel> utilisateurs = [];
  String? erreur;
  bool isLoading = false;

  Future<void> chargementUtilisateur() async {
    erreur = null;
    isLoading = true;
    try {
      await repository.fetchAllUsers();
    } catch (e) {
      erreur = e.toString();
      isLoading = false;
    } finally {
      isLoading = false;
    }
  }
}
