import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../model/team_model.dart';

class ListTeamController extends GetxController {
  var teams = <Team>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    getTeams();
  }

  Future<void> getTeams() async {
    try {
      isLoading(true);
      final response = await http.get(
        Uri.parse(
          "https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League",
        ),
      );

      if (response.statusCode == 200) {
        final result = premierLeagueModelFromJson(response.body);
        teams.assignAll(result.teams);
      }
    } finally {
      isLoading(false);
    }
  }
}
