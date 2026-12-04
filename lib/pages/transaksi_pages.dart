import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/data_model.dart';
import '../controller/keranjang_controller.dart';

class TransaksiPages extends StatefulWidget {
  const TransaksiPages({super.key});

  @override
  State<TransaksiPages> createState() => _TransaksiPagesState();
}

class _TransaksiPagesState extends State<TransaksiPages> {
  final DataModel makanan = Get.arguments;
  final KeranjangController keranjangController =
      Get.find<KeranjangController>();
  final TextEditingController jumlahController = TextEditingController(
    text: "1",
  );

  void konfirmasiPesanan() {
    int jumlah = int.tryParse(jumlahController.text) ?? 0;
    if (jumlah <= 0) {
      Get.snackbar("Peringatan", "Jumlah makanan minimal 1");
      return;
    }

    keranjangController.tambahKeKeranjang(makanan, jumlah);
    Get.back();
    Get.snackbar("Berhasil", "${makanan.nama} ($jumlah) masuk ke keranjang");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pilih Jumlah Pesanan")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              makanan.nama,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text("Harga: Rp${makanan.harga}"),
            const SizedBox(height: 8),
            Text(makanan.deskripsi),
            const SizedBox(height: 16),
            TextField(
              controller: jumlahController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Jumlah Makanan",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: konfirmasiPesanan,
                child: const Text("Konfirmasi"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
