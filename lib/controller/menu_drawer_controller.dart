
import 'package:pas_16moammarataturkpramuji/menu/home.dart';
import 'package:pas_16moammarataturkpramuji/menu/feat.dart';
import 'package:pas_16moammarataturkpramuji/menu/profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MenuDrawerController extends GetxController {
  final RxInt selectedIndex = 0.obs;

  List<Widget> listPages = [
    Home(),
    Feat(),
    Profile(),
  ];

  void changePage(int index) {
    selectedIndex.value = index;
  }
}