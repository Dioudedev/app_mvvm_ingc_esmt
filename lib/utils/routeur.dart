import 'package:app_mvvm_ingc_esmt/views/Page_accueil.dart';
import 'package:app_mvvm_ingc_esmt/views/Page_compteur.dart';
import 'package:app_mvvm_ingc_esmt/views/Page_profil.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  static const String routeInitiale = "/page-accueil";
  static final Map<String, WidgetBuilder> routes = {
    routeInitiale: (context) => PageAccueil(),
    '/page-profil': (context) => PageProfil(),
    '/Page-compteur': (context) => PageCompteur(),
  };
}
