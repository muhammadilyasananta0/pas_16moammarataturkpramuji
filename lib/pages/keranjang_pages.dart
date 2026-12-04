import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/keranjang_controller.dart';

class KeranjangPages extends StatelessWidget {
  KeranjangPages({super.key});

  final KeranjangController controller = Get.find<KeranjangController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Keranjang Pesanan")),
      body: Obx(() {
        if (controller.listKeranjang.isEmpty) {
          return const Center(child: Text("Keranjang masih kosong."));
        }

        final voucher = controller.voucherTerpilih.value;

        return Column(
          children: [
            // Daftar makanan yang sudah dipesan
            Expanded(
              child: ListView.builder(
                itemCount: controller.listKeranjang.length,
                itemBuilder: (context, index) {
                  final item = controller.listKeranjang[index];
                  int hargaItemTotal = item.makanan.harga * item.jumlah;

                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: ListTile(
                      title: Text(item.makanan.nama),
                      subtitle: Text(
                        "Rp${item.makanan.harga} x ${item.jumlah}",
                      ),
                      trailing: Text(
                        "Rp$hargaItemTotal",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Bagian Rincian Perhitungan & Info Voucher
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Kotak Info Voucher yang Sedang Dipakai
                  if (voucher != null)
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.green.shade300),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.local_offer,
                            color: Colors.green,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              "Voucher Aktif: ${voucher.nama} (${voucher.kode})",
                              style: const TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  // Subtotal
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Subtotal:"),
                      Text("Rp${controller.subtotal.toStringAsFixed(0)}"),
                    ],
                  ),

                  // Nominal Potongan Diskon (muncul jika voucher dipilih)
                  if (voucher != null) ...[
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Diskon (${(voucher.diskonPersen * 100).toInt()}%):",
                          style: const TextStyle(color: Colors.green),
                        ),
                        Text(
                          "- Rp${controller.nominalDiskon.toStringAsFixed(0)}",
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Setelah Diskon:"),
                        Text(
                          "Rp${controller.hargaSetelahDiskon.toStringAsFixed(0)}",
                        ),
                      ],
                    ),
                  ],

                  // PPN 5%
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("PPN (5%):"),
                      Text("Rp${controller.ppn.toStringAsFixed(0)}"),
                    ],
                  ),

                  const Divider(),

                  // Total Bayar Akhir
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total Bayar:",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        "Rp${controller.totalBayar.toStringAsFixed(0)}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Tombol Bayar
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        controller.bayarDanKosongkan();
                        Get.snackbar(
                          "Pembayaran Berhasil",
                          "Terima kasih sudah memesan!",
                        );
                      },
                      child: const Text("Bayar"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}
