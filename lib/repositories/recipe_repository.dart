import 'package:project_uts/controllers/recipe_controller.dart';
import 'package:project_uts/models/recipe_model.dart';
import 'package:project_uts/models/recipe_detail_model.dart';
import 'package:project_uts/services/user_recipe_firestore_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:project_uts/database/database_helper.dart';

class RecipeRepository {
  final RecipeController controller = RecipeController();
  final UserRecipeFirestoreService userService = UserRecipeFirestoreService();

  Future<List<Recipe>> getAllRecipes() async {
    final apiRecipes = await controller.getRecipes();
    final userRecipes = await userService.getUserRecipes();

    return [...userRecipes, ...apiRecipes];
  }

  Future<RecipeDetail?> getRecipeDetail(Recipe recipe) async {
    if (recipe.isUserRecipe) {
      return await controller.getUserRecipeDetail(recipe.id);
    }

    return await controller.getRecipeDetail(recipe.id);
  }

  Future<void> updateRecipe(Recipe recipe, RecipeDetail detail) async {
    if (recipe.isUserRecipe) {
      await controller.updateUserRecipe(recipe, detail);
    } else {
      await controller.updateRecipe(recipe);

      await controller.updateRecipeDetail(detail);
    }

    await DatabaseHelper.updateRecipeTitle(recipe.id, recipe.title);
  }

  Future<void> deleteRecipe(Recipe recipe) async {
    if (recipe.isUserRecipe) {
      await userService.deleteUserRecipe(recipe.id);
    } else {
      await controller.deleteRecipe(recipe.id);
      await controller.deleteRecipeDetail(recipe.id);
    }
  }

  Future<void> toggleLike(Recipe recipe) async {
    final userEmail = FirebaseAuth.instance.currentUser?.email;

    if (userEmail == null) return;

    recipe.isLiked = !recipe.isLiked;

    if (recipe.isLiked) {
      recipe.likes++;

      await DatabaseHelper.saveLikedRecipe(id: recipe.id, userEmail: userEmail);
    } else {
      recipe.likes--;

      await DatabaseHelper.removeLikedRecipe(recipe.id, userEmail);
    }

    if (recipe.isUserRecipe) {
      await controller.updateUserRecipeLike(
        recipe.id,
        recipe.isLiked,
        recipe.likes,
      );
    } else {
      await controller.updateRecipeLikeApi(
        recipe.id,
        recipe.isLiked,
        recipe.likes,
      );
    }
  }

  Future<void> toggleSave(Recipe recipe) async {
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) return;

    final userEmail = currentUser.email!;

    recipe.isSaved = !recipe.isSaved;

    if (recipe.isSaved) {
      await DatabaseHelper.saveRecipe(
        id: recipe.id,
        title: recipe.title,
        userEmail: userEmail,
      );
    } else {
      await DatabaseHelper.removeRecipe(recipe.id, userEmail);
    }

    if (recipe.isUserRecipe) {
      await controller.updateUserRecipeSave(recipe.id, recipe.isSaved);
    } else {
      await controller.updateRecipeSaveApi(recipe.id, recipe.isSaved);
    }
  }

  Future<void> updateLike(Recipe recipe, bool isLiked, int likes) async {
    if (recipe.isUserRecipe) {
      await controller.updateUserRecipeLike(recipe.id, isLiked, likes);
    } else {
      await controller.updateRecipeLikeApi(recipe.id, isLiked, likes);
    }
  }

  Future<void> updateSave(Recipe recipe, bool isSaved) async {
    if (recipe.isUserRecipe) {
      await controller.updateUserRecipeSave(recipe.id, isSaved);
    } else {
      await controller.updateRecipeSaveApi(recipe.id, isSaved);
    }
  }

  Future<void> addToRecentlyViewed(String recipeId) async {
    final userEmail = FirebaseAuth.instance.currentUser?.email ?? "";

    await DatabaseHelper.insertRecentRecipe(id: recipeId, userEmail: userEmail);
  }

  Future<List<Recipe>> getRecentlyViewedRecipes() async {
    final userEmail = FirebaseAuth.instance.currentUser?.email ?? "";

    final recentData = await DatabaseHelper.getRecentRecipes(userEmail);

    final allRecipes = await getAllRecipes();

    List<Recipe> recentRecipes = [];

    for (final item in recentData) {
      try {
        final recipe = allRecipes.firstWhere((r) => r.id == item["id"]);

        recentRecipes.add(recipe);
      } catch (_) {}
    }

    return recentRecipes;
  }

  Future<Set<String>> getSavedRecipeIds() async {
    final userEmail = FirebaseAuth.instance.currentUser?.email ?? "";

    final savedRecipes = await DatabaseHelper.getSavedRecipes(userEmail);

    return savedRecipes.map((e) => e['id'].toString()).toSet();
  }

  Future<Set<String>> getLikedRecipeIds() async {
    final userEmail = FirebaseAuth.instance.currentUser?.email ?? "";

    final likedRecipes = await DatabaseHelper.getLikedRecipes(userEmail);

    return likedRecipes.map((e) => e['id'].toString()).toSet();
  }
}
