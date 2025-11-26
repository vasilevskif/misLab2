import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/meal_model.dart';

class MealCard extends StatelessWidget {
final MealModel meal;
MealCard({required this.meal});

@override
Widget build(BuildContext context) {
return Card(
elevation: 3,
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
clipBehavior: Clip.hardEdge,
child: Column(
crossAxisAlignment: CrossAxisAlignment.stretch,
children: [
Expanded(
child: CachedNetworkImage(
imageUrl: meal.strMealThumb,
fit: BoxFit.cover,
placeholder: (c, s) => Center(child: CircularProgressIndicator()),
errorWidget: (c, s, e) => Icon(Icons.error),
),
),
Padding(
padding: EdgeInsets.all(8),
child: Text(meal.strMeal, style: TextStyle(fontSize: 14), maxLines: 2, overflow: TextOverflow.ellipsis),
),
],
),
);
}
}