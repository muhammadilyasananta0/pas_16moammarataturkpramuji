import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/list_team_controller.dart';
import '../routes.dart';

class Feat extends StatelessWidget {
  Feat({super.key});

  final ListTeamController controller = Get.put(ListTeamController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          itemCount: controller.teams.length,
          itemBuilder: (context, index) {
            final team = controller.teams[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                title: Text(team.strTeam),
                subtitle: Text(team.strStadium),
                onTap: () {
                  Get.toNamed(Routes.detailPages, arguments: team);
                },
              ),
            );
          },
        );
      }),
    );
  }
}
