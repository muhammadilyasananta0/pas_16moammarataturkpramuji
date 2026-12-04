import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/team_model.dart';

class DetailPages extends StatelessWidget {
  const DetailPages({super.key});

  @override
  Widget build(BuildContext context) {
    final Team team = Get.arguments;

    return Scaffold(
      appBar: AppBar(title: Text(team.strTeam)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                team.strBadge,
                height: 120,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.shield, size: 100, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              team.strTeam,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              team.strDescriptionEn.isEmpty
                  ? "Deskripsi tidak tersedia."
                  : team.strDescriptionEn,
            ),
          ],
        ),
      ),
    );
  }
}
