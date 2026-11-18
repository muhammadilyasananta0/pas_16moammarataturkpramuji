import 'package:get/get.dart';

class ListKulinerController extends GetxController {
  final RxList<Map<String, dynamic>> listKuliner =
      <Map<String, dynamic>>[
        {
          'nama': 'Nasi Goreng Spesial',
          'deskripsi': 'Nasi goreng khas Indonesia dengan bumbu rempah.',
          'harga': 18000,
        },
        {
          'nama': 'Ayam Bakar Madu',
          'deskripsi': 'Sate ayam dengan bumbu kacang yang gurih.',
          'harga': 25000,
        },
        {
          'nama': 'Sate Ayam Madura',
          'deskripsi': 'Bakso daging sapi dengan kuah kaldu hangat.',
          'harga': 15000,
        },
        {
          'nama': 'Mie Ayam Bakso',
          'deskripsi': 'Daging sapi dengan bumbu rendang khas Minang.',
          'harga': 30000,
        },
        {
          'nama': 'Es Teh Manis',
          'deskripsi': 'Sayuran segar dengan saus kacang khas Indonesia.',
          'harga': 20000,
        },
      ].obs;
}
