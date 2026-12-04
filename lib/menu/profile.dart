import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/keranjang_controller.dart';

class Profile extends StatelessWidget {
  Profile({super.key});

  final KeranjangController controller = Get.isRegistered<KeranjangController>()
      ? Get.find<KeranjangController>()
      : Get.put(KeranjangController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kartu Profil Utama
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color.fromARGB(255, 0, 0, 184),
                    Color.fromRGBO(23, 32, 48, 1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: const [
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 40,
                      color: Color.fromARGB(255, 2, 109, 202),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Moammar Ataturk Pramuji",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "11 RPL 3(16)",
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Hallo",
                          style: TextStyle(color: Colors.white60, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Judul Bagian Voucher
            const Text(
              "Voucher Diskon",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Daftar Voucher
            Expanded(
              child: ListView.builder(
                itemCount: controller.daftarVoucher.length,
                itemBuilder: (context, index) {
                  final voucher = controller.daftarVoucher[index];

                  return Obx(() {
                    bool isDipilih =
                        controller.voucherTerpilih.value?.kode == voucher.kode;

                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      color: isDipilih ? Colors.blue.shade50 : null,
                      child: ListTile(
                        leading: const Icon(
                          Icons.local_offer,
                          color: Colors.blue,
                        ),
                        title: Text(
                          voucher.nama,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text("Kode: ${voucher.kode}"),
                        trailing: ElevatedButton(
                          onPressed: () {
                            controller.pilihVoucher(voucher);
                            if (controller.voucherTerpilih.value != null) {
                              Get.snackbar(
                                "Voucher Dipakai",
                                "${voucher.nama} aktif di keranjang",
                              );
                            } else {
                              Get.snackbar(
                                "Voucher Dilepas",
                                "Pembelian kembali tanpa voucher",
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isDipilih ? Colors.green : null,
                            foregroundColor: isDipilih ? Colors.white : null,
                          ),
                          child: Text(isDipilih ? "Dipilih" : "Pilih"),
                        ),
                      ),
                    );
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
