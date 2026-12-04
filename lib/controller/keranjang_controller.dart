import 'package:get/get.dart';
import '../model/data_model.dart';

class ItemKeranjang {
  final DataModel makanan;
  int jumlah;

  ItemKeranjang({required this.makanan, required this.jumlah});
}

class VoucherModel {
  final String kode;
  final String nama;
  final double diskonPersen; // contoh: 0.10 untuk 10%

  VoucherModel({
    required this.kode,
    required this.nama,
    required this.diskonPersen,
  });
}

class KeranjangController extends GetxController {
  var listKeranjang = <ItemKeranjang>[].obs;

  // Daftar voucher tanpa minimal belanja
  final List<VoucherModel> daftarVoucher = [
    VoucherModel(
      kode: "HEMAT10",
      nama: "Diskon 10% Semua Menu",
      diskonPersen: 0.10,
    ),
    VoucherModel(
      kode: "MAKAN20",
      nama: "Diskon 20% Spesial Pelajar",
      diskonPersen: 0.20,
    ),
    VoucherModel(
      kode: "SULTAN30",
      nama: "Diskon 30% Tanpa Syarat",
      diskonPersen: 0.30,
    ),
  ];

  // Voucher yang sedang dipilih (null kalau tidak pakai voucher)
  var voucherTerpilih = Rxn<VoucherModel>();

  void pilihVoucher(VoucherModel voucher) {
    if (voucherTerpilih.value?.kode == voucher.kode) {
      // Kalau diklik lagi, batalkan pilihan voucher
      voucherTerpilih.value = null;
    } else {
      voucherTerpilih.value = voucher;
    }
  }

  void tambahKeKeranjang(DataModel makanan, int jumlah) {
    int index = listKeranjang.indexWhere(
      (item) => item.makanan.nama == makanan.nama,
    );
    if (index != -1) {
      listKeranjang[index].jumlah += jumlah;
      listKeranjang.refresh();
    } else {
      listKeranjang.add(ItemKeranjang(makanan: makanan, jumlah: jumlah));
    }
  }

  double get subtotal {
    double total = 0;
    for (var item in listKeranjang) {
      total += item.makanan.harga * item.jumlah;
    }
    return total;
  }

  double get nominalDiskon {
    if (voucherTerpilih.value == null) return 0;
    return subtotal * voucherTerpilih.value!.diskonPersen;
  }

  double get hargaSetelahDiskon => subtotal - nominalDiskon;

  double get ppn => hargaSetelahDiskon * 0.05;

  double get totalBayar => hargaSetelahDiskon + ppn;

  void bayarDanKosongkan() {
    listKeranjang.clear();
    voucherTerpilih.value = null;
  }
}
