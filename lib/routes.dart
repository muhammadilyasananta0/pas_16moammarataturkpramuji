import 'package:get/get.dart';
import 'package:pas_16moammarataturkpramuji/pages/login_pages.dart';
import 'package:pas_16moammarataturkpramuji/pages/menu_drawer_pages.dart';
import 'package:pas_16moammarataturkpramuji/pages/detail_pages.dart';
import 'pages/transaksi_pages.dart';
import 'pages/keranjang_pages.dart';

class Routes {
  static const String loginPages = "/loginPages";
  static const String menuDrawerPages = "/menuDrawerPages";
  static const String detailPages = "/detailPages";
  static const String keranjangPages = "/keranjangPages";
  static const String transaksiPages = "/transaksiPages";

  static final myPages = [
    GetPage(name: loginPages, page: () => LoginPages()),
    GetPage(name: menuDrawerPages, page: () => MenuDrawerPages()),
    GetPage(name: detailPages, page: () => DetailPages()),
    GetPage(name: keranjangPages, page: () => KeranjangPages()),
    GetPage(name: transaksiPages, page: () => TransaksiPages()),
  ];
}
