import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:project_uts/models/recipe_model.dart';
import 'package:project_uts/models/recipe_detail_model.dart';

class FirestoreService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<List<Recipe>> getRecipes() async {
    final snapshot = await firestore.collection("recipes").get();

    return snapshot.docs.map((doc) {
      final data = doc.data();

      return Recipe(
        id: doc.id,
        title: data["title"],
        image: data["image"],
        user: data["user"],
        categories: List<String>.from(data["categories"]),
        likes: data["likes"] ?? 0,
      );
    }).toList();
  }

  Future<Recipe> addRecipe(Recipe recipe) async {
    final docRef = await firestore.collection("recipes").add({
      "title": recipe.title,
      "image": recipe.image,
      "user": recipe.user,
      "categories": recipe.categories,
      "likes": recipe.likes,
    });

    return Recipe(
      id: docRef.id,
      title: recipe.title,
      image: recipe.image,
      user: recipe.user,
      categories: recipe.categories,
      likes: recipe.likes,
    );
  }

  Future<void> deleteRecipe(String id) async {
    await firestore.collection("recipes").doc(id).delete();
  }

  Future<void> addRecipeDetail(RecipeDetail detail) async {
    await firestore.collection("recipe_details").doc(detail.recipeId).set({
      "recipeId": detail.recipeId,
      "description": detail.description,
      "servings": detail.servings,
      "time": detail.time,
      "kcal": detail.kcal,
      "ingredients": detail.ingredients,
      "steps": detail.steps,
    });
  }

  Future<RecipeDetail?> getRecipeDetail(String recipeId) async {
    final snapshot = await firestore
        .collection("recipe_details")
        .doc(recipeId)
        .get();

    if (!snapshot.exists) return null;

    final data = snapshot.data()!;

    return RecipeDetail(
      recipeId: data["recipeId"],
      description: data["description"],
      servings: data["servings"],
      time: data["time"],
      kcal: data["kcal"],
      ingredients: List<String>.from(data["ingredients"]),
      steps: List<String>.from(data["steps"]),
    );
  }

  Future<void> deleteRecipeDetail(String recipeId) async {
    await firestore.collection("recipe_details").doc(recipeId).delete();
  }
}
