class RecipeDetail {
  String recipeId;
  String description;
  int servings;
  int time;
  int kcal;
  List<String> ingredients;
  List<String> steps;

  RecipeDetail({
    required this.recipeId,
    required this.description,
    required this.servings,
    required this.time,
    required this.kcal,
    required this.ingredients,
    required this.steps,
  });

  factory RecipeDetail.fromJson(Map<String, dynamic> json) {
    return RecipeDetail(
      recipeId: json["recipeId"].toString(),
      description: json["description"] ?? "",
      servings: (json["servings"] ?? 0).toInt(),
      time: (json["time"] ?? 0).toInt(),
      kcal: (json["kcal"] ?? 0).toInt(),
      ingredients: List<String>.from(json["ingredients"] ?? []),
      steps: List<String>.from(json["steps"] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "recipeId": recipeId,
      "description": description,
      "servings": servings,
      "time": time,
      "kcal": kcal,
      "ingredients": ingredients,
      "steps": steps,
    };
  }
}
