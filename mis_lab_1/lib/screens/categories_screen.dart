import 'package:flutter/material.dart';
import 'package:mis_lab_1/models/category_model.dart';
import 'package:mis_lab_1/services/api_service.dart';
import 'package:mis_lab_1/screens/meals_screen.dart';
import 'package:mis_lab_1/widgets/category_card.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late Future<List<CategoryModel>> _future;
  String _query = "";

  @override
  void initState() {
    super.initState();
    _future = ApiService().fetchCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Categories")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search categories",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),

          Expanded(
            child: FutureBuilder<List<CategoryModel>>(
              future: _future,
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snap.hasError) {
                  return Center(child: Text("Error: ${snap.error}"));
                }

                final categories = snap.data!
                    .where((c) => c.strCategory
                        .toLowerCase()
                        .contains(_query.toLowerCase()))
                    .toList();

                return ListView.builder(
                  itemCount: categories.length,
                  itemBuilder: (context, i) {
                    final c = categories[i];
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                MealsScreen(category: c.strCategory),
                          ),
                        );
                      },
                      child: CategoryCard(category: c),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
