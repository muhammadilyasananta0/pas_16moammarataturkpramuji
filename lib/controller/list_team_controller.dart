import 'package:pas_16moammarataturkpramuji/model/team_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ListTeamController extends GetxController {
  var isLoading = true.obs;
  var listTeam = <PremierLeagueModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  void fetchProducts() async {
    try {
      isLoading.value = true;
      final url = Uri.parse("https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php? l=English%20Premier%20League");
      
      final response = await http.get(url).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw Exception("Koneksi timeout, periksa internet kamu");
        },
      );

      if (response.statusCode == 200) {
        var data = premierLeagueModelFromJson(response.body);
        listTeam.assignAll([data]);
      } else {
        Get.snackbar("Error", "Gagal mengambil data (${response.statusCode})");
      }
    } catch (e) {
      Get.snackbar("Gagal", e.toString());
      print("Error Fetching Data: $e");
    } finally {
      isLoading.value = false;
    }
  }
}