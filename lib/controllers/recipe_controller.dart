import 'package:project_uts/models/recipe_model.dart';
import 'package:project_uts/services/recipe_service.dart';
import 'package:project_uts/models/recipe_detail_model.dart';
import 'package:dio/dio.dart';
import 'package:project_uts/services/user_recipe_firestore_service.dart';

class RecipeController {
  final RecipeService _service = RecipeService();
  final UserRecipeFirestoreService _userService = UserRecipeFirestoreService();
  final Dio dio = Dio();

  Future<List<Recipe>> getRecipes() async {
    return await _service.getRecipes();
  }

  Future<RecipeDetail?> getRecipeDetail(String recipeId) async {
    return await _service.getRecipeDetail(recipeId);
  }

  Future<RecipeDetail?> getUserRecipeDetail(String recipeId) async {
    return await _userService.getUserRecipeDetail(recipeId);
  }

  Future<Recipe> addRecipe(Recipe recipe) async {
    return await _service.addRecipe(recipe);
  }

  Future<void> addUserRecipe(Recipe recipe, RecipeDetail detail) async {
    await _userService.addUserRecipe(recipe, detail);
  }

  Future<void> addRecipeDetail(RecipeDetail detail) async {
    await _service.addRecipeDetail(detail);
  }

  Future<void> updateRecipe(Recipe recipe) async {
    await _service.updateRecipe(recipe);
  }

  Future<void> updateRecipeDetail(RecipeDetail detail) async {
    await _service.updateRecipeDetail(detail);
  }

  Future<void> updateUserRecipe(Recipe recipe, RecipeDetail detail) async {
    await _userService.updateUserRecipe(recipe, detail);
  }

  Future<void> deleteRecipe(String id) async {
    await _service.deleteRecipe(id);
  }

  Future<void> deleteRecipeDetail(String recipeId) async {
    await _service.deleteRecipeDetail(recipeId);
  }

  Future<void> updateRecipeLikeApi(String id, bool isLiked, int likes) async {
    await dio.put(
      "https://6a15886e91ff9a63de0850b3.mockapi.io/recipe/$id",
      data: {"isLiked": isLiked, "likes": likes},
    );
  }

  Future<void> updateRecipeSaveApi(String id, bool isSaved) async {
    await dio.put(
      "https://6a15886e91ff9a63de0850b3.mockapi.io/recipe/$id",
      data: {"isSaved": isSaved},
    );
  }

  Future<void> updateUserRecipeLike(String id, bool isLiked, int likes) async {
    await _userService.updateRecipeLike(id, isLiked, likes);
  }

  Future<void> updateUserRecipeSave(String id, bool isSaved) async {
    await _userService.updateRecipeSave(id, isSaved);
  }
}
