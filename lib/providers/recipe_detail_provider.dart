import 'package:flutter/material.dart';
import 'package:project_uts/models/recipe_model.dart';
import 'package:project_uts/models/recipe_detail_model.dart';
import 'package:project_uts/repositories/recipe_repository.dart';

class RecipeDetailProvider extends ChangeNotifier {
  final RecipeRepository repository = RecipeRepository();

  RecipeDetail? detail;
  bool isLoading = false;

  Future<void> loadDetail(Recipe recipe) async {
    isLoading = true;
    notifyListeners();

    detail = await repository.getRecipeDetail(recipe);

    await repository.addToRecentlyViewed(recipe.id);

    isLoading = false;
    notifyListeners();
  }
}
