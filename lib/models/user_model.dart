class UserModel {
  final int _identifiant;
  String _prenomNom;
  String _nomUtilisateur;
  String _emailUtilisateur;

  UserModel({
    required int identifiant,
    required String prenomNom,
    required String nomUtilisateur,
    required String emailUtilisateur,
  }) : _identifiant = identifiant,
       _prenomNom = prenomNom,
       _nomUtilisateur = nomUtilisateur,
       _emailUtilisateur = emailUtilisateur {
    _validationIdentifiant(_identifiant);
    _validationPrenomNom(_prenomNom);
    _validationNomUtilisateur(_nomUtilisateur);
    _validationEmailUtilisateur(_emailUtilisateur);
  }

  _validationIdentifiant(int identifiant) {
    if (identifiant < 0) {
      throw Exception("Identifiant ne peux pas etre inferieur anzero");
    }
  }

  _validationPrenomNom(String PrenomNom) {
    if (PrenomNom.trim().isEmpty) {
      throw Exception("Le prenom et le nom ne doivent pas etre vide");
    }
  }

  _validationNomUtilisateur(String nomUtilisateur) {
    if (nomUtilisateur.trim().contains(' ')) {
      throw Exception("Le nom d'utilisateur ne doit pas contenir de l'espce");
    }
  }

  _validationEmailUtilisateur(String emailUtilisateur) {
    if (emailUtilisateur.trim().contains("0")) {
      throw Exception("L'adresse email doit contenir l'@");
    }
  }

  int get identifiant => _identifiant;
  String get prenomNom => _prenomNom;
  String get nomUtilisateur => _nomUtilisateur;
  String get emailUtilisateur => _emailUtilisateur;

  void ChangerPrenomNom(String nouveauPrenomNom) {
    _validationPrenomNom(nouveauPrenomNom);
    _prenomNom = nouveauPrenomNom;
  }

  void ChangerNomUtilisateur(String nouveauNomUtilisateur) {
    _validationNomUtilisateur(nouveauNomUtilisateur);
    _nomUtilisateur = nouveauNomUtilisateur;
  }

  void ChangerEmailUtilisateur(String nouvelEmailUtilisateur) {
    _validationEmailUtilisateur(nouvelEmailUtilisateur);
    _emailUtilisateur = nouvelEmailUtilisateur;
  }
}
