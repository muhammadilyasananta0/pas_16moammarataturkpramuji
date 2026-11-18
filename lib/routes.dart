import 'package:get/get.dart';
import 'package:pas_16moammarataturkpramuji/pages/login_pages.dart';
import 'package:pas_16moammarataturkpramuji/pages/menu_drawer_pages.dart';
import 'package:pas_16moammarataturkpramuji/pages/detail_pages.dart';

class Routes {
  //static const String registration = "/registration";
  static const String loginPages = "/loginPages";
  static const String menuDrawerPages = "/menuDrawerPages";
  static const String detailPages = "/detailPages";

  static final myPages = [
    //GetPage(name: registration, page: () => RegistrationPages()),
    GetPage(name: loginPages, page: () => LoginPages()),
    GetPage(name: menuDrawerPages, page: () => MenuDrawerPages()),
    GetPage(name: detailPages, page: () => DetailPages()),
  ];
}