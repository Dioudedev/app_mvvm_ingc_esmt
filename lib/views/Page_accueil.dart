import 'package:app_mvvm_ingc_esmt/Repository/api_use_repository.dart';
import 'package:app_mvvm_ingc_esmt/app_state.dart';
import 'package:app_mvvm_ingc_esmt/view_models/user_view_model.dart';
import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget {
  PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  late UserViewModel _uvm;

  void initState() {
    super.initState();
    _uvm = UserViewModel(ApiUseRepository());
    _uvm.chargementUtilisateur();
    _recupereUser();
  }

  Future<void> _recupereUser() async {
    await _uvm.chargementUtilisateur();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Accueil"),
        actions: [
          IconButton(
            onPressed: () {
              print("Passe en mode clair");
              AppState().themeChoisi = ThemeMode.light;
              AppState().update(() {});
            },
            icon: Icon(Icons.light_mode),
          ),
          IconButton(
            onPressed: () {
              print("Passe en mode sombre");
              AppState().themeChoisi = ThemeMode.dark;
              AppState().update(() {});
            },
            icon: Icon(Icons.dark_mode),
          ),
        ],
      ),
      body: Center(child: _buildBody(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_uvm.isLoading) {
      return CircularProgressIndicator();
    }
    if (_uvm.erreur != null) {
      return Text(
        "une erreur est survenue : ${_uvm.erreur!}",
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      );
    }
    if (_uvm.utilisateurs.isEmpty) {
      return Text("Aucun utilisateur trouve");
    }

    return ListView.separated(
      itemBuilder: (context, index) {
        final user = _uvm.utilisateurs[index];
        return ListTile(
          title: Text(user.prenomNom),
          subtitle: Text(user.emailUtilisateur),
          leading: CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage(
              "https://i.pravatar.cc/160?im=${user.identifiant}",
            ),
          ),
        );
      },
      separatorBuilder: (context, index) => Divider(height: 3),
      itemCount: _uvm.utilisateurs.length,
    );
  }
}
