import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_16moammarataturkpramuji/controller/list_team_controller.dart';
import 'package:pas_16moammarataturkpramuji/model/team_model.dart';
import 'package:pas_16moammarataturkpramuji/routes.dart';

class Feat extends StatelessWidget {
  Feat({super.key});

    final ListTeamController controller =
      Get.isRegistered<ListTeamController>()
        ? Get.find<ListTeamController>()
        : Get.put(ListTeamController());

  final Color cardColor = const Color.fromRGBO(23, 32, 48, 1);

  // Membuka halaman detail produk
  void bukaDetail(dynamic produk) {
    Get.toNamed(
      Routes.detailPages,
      arguments: produk,
    );
  }

  // Menghapus produk dari list local state
  void hapusProduk(int index) {
    final team = controller.listTeam[index];

    controller.listTeam.removeAt(index);

    Get.snackbar(
      "Team Dihapus",
      "${team.strTeam ?? 'Team'} berhasil dihapus",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Refresh daftar produk dari API
  Future<void> refreshProduk() async {
    controller.fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Feat"),
        backgroundColor: cardColor,
        foregroundColor: Colors.white,
      ),
      body: Obx(
        () {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (controller.listTeam.isEmpty) {
            return const Center(
              child: Text("Data team kosong"),
            );
          }

          return RefreshIndicator(
            onRefresh: refreshProduk,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "List Team",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Scroll horizontal dari kiri ke kanan (Default LTR)
                    SizedBox(
                      height: 200,
                      child: GridView.builder(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        itemCount: controller.listTeam.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 1,
                          mainAxisExtent: 160, // Lebar card horizontal
                          mainAxisSpacing: 12,
                        ),
                        itemBuilder: (context, index) {
                          final team = controller.listTeam[index];

                          return Dismissible(
                            key: ValueKey(
                                (team.idTeam ?? index).toString() + index.toString()),
                            direction: DismissDirection.down,
                            background: Container(
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.delete,
                                color: Colors.white,
                              ),
                            ),
                            onDismissed: (direction) {
                              hapusProduk(index);
                            },
                            child: Card(
                              color: cardColor,
                              margin: EdgeInsets.zero,
                              elevation: 4,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: InkWell(
                                onTap: () => bukaDetail(team),
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        team.strTeam ?? "-",
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const Spacer(),
                                      Text(
                                        team.strDescriptionEn ?? "-",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.greenAccent,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      const Align(
                                        alignment: Alignment.bottomRight,
                                        child: Icon(
                                          Icons.arrow_forward_ios,
                                          color: Colors.white70,
                                          size: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

extension on PremierLeagueModel {
  get strTeam => null;

  get idTeam => null;

  get strDescriptionEn => null;
}