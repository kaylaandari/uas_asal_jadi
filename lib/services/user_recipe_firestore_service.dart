import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:project_uts/models/recipe_model.dart';
import 'package:project_uts/models/recipe_detail_model.dart';

class UserRecipeFirestoreService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> addUserRecipe(Recipe recipe, RecipeDetail detail) async {
    final doc = firestore.collection("user_recipes").doc();

    await doc.set({
      "id": doc.id,
      "title": recipe.title,
      "image": recipe.image,
      "user": recipe.user,
      "categories": recipe.categories,
      "likes": recipe.likes,
      "isUserRecipe": true,

      "createdAt": FieldValue.serverTimestamp(),

      "description": detail.description,
      "servings": detail.servings,
      "time": detail.time,
      "kcal": detail.kcal,
      "ingredients": detail.ingredients,
      "steps": detail.steps,
    });
  }

  Future<List<Recipe>> getUserRecipes() async {
    final snapshot = await firestore
        .collection("user_recipes")
        .orderBy("createdAt", descending: true)
        .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();

      data["isUserRecipe"] = true;

      return Recipe.fromJson(data);
    }).toList();
  }

  Future<RecipeDetail?> getUserRecipeDetail(String recipeId) async {
    final doc = await firestore.collection("user_recipes").doc(recipeId).get();

    if (!doc.exists) return null;

    final data = doc.data()!;

    return RecipeDetail(
      recipeId: recipeId,
      description: data["description"] ?? "",
      servings: data["servings"] ?? 0,
      time: data["time"] ?? 0,
      kcal: data["kcal"] ?? 0,
      ingredients: List<String>.from(data["ingredients"] ?? []),
      steps: List<String>.from(data["steps"] ?? []),
    );
  }

  Future<void> deleteUserRecipe(String recipeId) async {
    await firestore.collection("user_recipes").doc(recipeId).delete();
  }

  Future<void> updateRecipeLike(String id, bool isLiked, int likes) async {
    await firestore.collection("user_recipes").doc(id).update({
      "isLiked": isLiked,
      "likes": likes,
    });
  }

  Future<void> updateRecipeSave(String id, bool isSaved) async {
    await firestore.collection("user_recipes").doc(id).update({
      "isSaved": isSaved,
    });
  }

  Future<void> updateUserRecipe(Recipe recipe, RecipeDetail detail) async {
    await firestore.collection("user_recipes").doc(recipe.id).update({
      "title": recipe.title,
      "image": recipe.image,
      "categories": recipe.categories,

      "description": detail.description,
      "servings": detail.servings,
      "time": detail.time,
      "kcal": detail.kcal,
      "ingredients": detail.ingredients,
      "steps": detail.steps,
    });
  }
}
