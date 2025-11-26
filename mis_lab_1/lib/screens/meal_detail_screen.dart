import 'package:flutter/material.dart';
import 'package:mis_lab_1/models/meal_model.dart';
import 'package:mis_lab_1/services/api_service.dart';
import 'package:url_launcher/url_launcher.dart';

class MealDetailScreen extends StatefulWidget {
  final String id;

  const MealDetailScreen({super.key, required this.id});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  late Future<MealModel?> _future;

  @override
  void initState() {
    super.initState();
    _future = ApiService().getMealById(widget.id);
  }

  Future<void> _openYoutube(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Meal Details")),
      body: FutureBuilder<MealModel?>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snap.hasError) {
            return Center(child: Text("Error: ${snap.error}"));
          }

          final meal = snap.data;
          if (meal == null) {
            return const Center(child: Text("Meal not found"));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    meal.strMealThumb,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 16),

                Text(
                  meal.strMeal,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),
                const Text(
                  "Ingredients:",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 6),

                ...?meal.ingredients?.map((ing) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Text("• $ing"),
                    )),

                const SizedBox(height: 20),
                const Text(
                  "Instructions:",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 6),

                Text(
                  meal.instructions ?? "No instructions available.",
                  style: const TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 20),

                if ((meal as dynamic).youtube != null &&
                    (meal as dynamic).youtube.toString().isNotEmpty)
                  ElevatedButton.icon(
                    onPressed: () => _openYoutube((meal as dynamic).youtube),
                    icon: const Icon(Icons.video_call),
                    label: const Text("Watch on YouTube"),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
