import 'package:flutter/material.dart';
import 'package:project_uts/models/recipe_model.dart';
import 'package:project_uts/repositories/recipe_repository.dart';

class RecipeProvider extends ChangeNotifier {
  final RecipeRepository _repository = RecipeRepository();

  List<Recipe> _recipes = [];

  List<Recipe> get recipes => _recipes;

  bool _loaded = false;

  bool get loaded => _loaded;

  Future<void> loadRecipes() async {
    try {
      final data = await _repository.getAllRecipes();

      final savedIds = await _repository.getSavedRecipeIds();
      final likedIds = await _repository.getLikedRecipeIds();

      for (final recipe in data) {
        recipe.isSaved = savedIds.contains(recipe.id);
        recipe.isLiked = likedIds.contains(recipe.id);
      }

      _recipes = data.reversed.toList();

      _loaded = true;
      notifyListeners();
    } catch (e) {
      _loaded = true;
      notifyListeners();
    }
  }

  Future<void> refreshRecipes() async {
    final data = await _repository.getAllRecipes();

    final savedIds = await _repository.getSavedRecipeIds();
    final likedIds = await _repository.getLikedRecipeIds();

    for (final recipe in data) {
      recipe.isSaved = savedIds.contains(recipe.id);
      recipe.isLiked = likedIds.contains(recipe.id);
    }

    _recipes = data.reversed.toList();

    notifyListeners();
  }

  Future<void> toggleLike(String id) async {
    final index = _recipes.indexWhere((e) => e.id == id);

    if (index == -1) return;

    final recipe = _recipes[index];

    await _repository.toggleLike(recipe);

    notifyListeners();
  }

  Future<void> toggleSave(String id) async {
    final index = _recipes.indexWhere((e) => e.id == id);

    if (index == -1) return;

    final recipe = _recipes[index];

    await _repository.toggleSave(recipe);

    notifyListeners();
  }

  List<Recipe> getUserRecipes(String username) {
    return _recipes.where((e) => e.user == username).toList();
  }

  int getTotalLikes(String username) {
    return _recipes
        .where((e) => e.user == username)
        .fold(0, (sum, recipe) => sum + recipe.likes);
  }

  Future<void> removeRecipe(String id) async {
    final recipe = _recipes.firstWhere((e) => e.id == id);

    await _repository.deleteRecipe(recipe);

    _recipes.removeWhere((e) => e.id == id);

    notifyListeners();
  }
}
