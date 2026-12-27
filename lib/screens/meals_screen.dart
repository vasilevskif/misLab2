import 'package:flutter/material.dart';
import 'package:mis_lab_1/models/meal_model.dart';
import 'package:mis_lab_1/services/api_service.dart';
import 'package:mis_lab_1/screens/meal_detail_screen.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  late Future<List<MealModel>> _futureMeals;
  String _search = "";

  @override
  void initState() {
    super.initState();
    _futureMeals = ApiService().fetchMealsByCategory(widget.category);
  }

  Future<void> _searchMeals(String query) async {
    setState(() {
      _search = query;
      if (query.isEmpty) {
        _futureMeals = ApiService().fetchMealsByCategory(widget.category);
      } else {
        _futureMeals = ApiService().searchMeals(query);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search meals...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: _searchMeals,
            ),
          ),

          Expanded(
            child: FutureBuilder<List<MealModel>>(
              future: _futureMeals,
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snap.hasError) {
                  return Center(child: Text("Error: ${snap.error}"));
                }

                final meals = snap.data ?? [];

                if (meals.isEmpty) {
                  return const Center(child: Text("No meals found."));
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.8,
                  ),
                  itemCount: meals.length,
                  itemBuilder: (context, i) {
                    final m = meals[i];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MealDetailScreen(id: m.idMeal),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                m.strMealThumb,
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            m.strMeal,
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
