import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/list_kuliner_controller.dart';
import '../controller/keranjang_controller.dart';
import '../routes.dart';

class Home extends StatelessWidget {
  Home({super.key});

  final KeranjangController keranjangController = Get.put(
    KeranjangController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: menuMakanan.length,
        itemBuilder: (context, index) {
          final item = menuMakanan[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text(item.nama),
              subtitle: Text("Rp${item.harga}"),
              onTap: () {
                Get.toNamed(Routes.transaksiPages, arguments: item);
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed(Routes.keranjangPages);
        },
        child: const Icon(Icons.shopping_cart),
      ),
    );
  }
}
