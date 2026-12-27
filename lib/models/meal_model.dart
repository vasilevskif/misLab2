class MealModel {
  final String idMeal;
  final String strMeal;
  final String strMealThumb;
  final String? instructions;
  final List<String>? ingredients;
  final String? youtube;

  MealModel({
    required this.idMeal,
    required this.strMeal,
    required this.strMealThumb,
    this.instructions,
    this.ingredients,
    this.youtube,
  });

  factory MealModel.fromFilterJson(Map<String, dynamic> json) {
    return MealModel(
      idMeal: json['idMeal'] ?? '',
      strMeal: json['strMeal'] ?? '',
      strMealThumb: json['strMealThumb'] ?? '',
    );
  }

  factory MealModel.fromLookupJson(Map<String, dynamic> json) {
    List<String> ingredients = [];
    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];
      if (ingredient != null &&
          ingredient.toString().trim().isNotEmpty) {
        ingredients.add('${measure ?? ''} ${ingredient}'.trim());
      }
    }

    return MealModel(
      idMeal: json['idMeal'] ?? '',
      strMeal: json['strMeal'] ?? '',
      strMealThumb: json['strMealThumb'] ?? '',
      instructions: json['strInstructions'],
      ingredients: ingredients,
      youtube: json['strYoutube'],
    );
  }
}
