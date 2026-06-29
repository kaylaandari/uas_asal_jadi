import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:project_uts/models/recipe_model.dart';
import 'package:project_uts/models/recipe_detail_model.dart';

class RecipeService {
  static const String recipeUrl =
      "https://6a15886e91ff9a63de0850b3.mockapi.io/recipe";

  static const String detailUrl =
      "https://6a15886e91ff9a63de0850b3.mockapi.io/recipeDetails";

  Future<List<Recipe>> getRecipes() async {
    final response = await http.get(Uri.parse(recipeUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data.map((e) => Recipe.fromJson(e)).toList();
    }

    throw Exception("Failed to load recipes");
  }

  Future<RecipeDetail?> getRecipeDetail(String recipeId) async {
    final response = await http.get(Uri.parse(detailUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      try {
        final json = data.firstWhere(
          (e) => e["recipeId"].toString() == recipeId,
        );

        return RecipeDetail.fromJson(json);
      } catch (_) {
        return null;
      }
    }

    throw Exception("Failed to load recipe detail");
  }

  Future<Recipe> addRecipe(Recipe recipe) async {
    final response = await http.post(
      Uri.parse(recipeUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(recipe.toJson()),
    );

    if (response.statusCode == 201) {
      return Recipe.fromJson(jsonDecode(response.body));
    }

    throw Exception("Failed to add recipe");
  }

  Future<void> addRecipeDetail(RecipeDetail detail) async {
    final response = await http.post(
      Uri.parse(detailUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(detail.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception("Failed to add recipe detail");
    }
  }

  Future<void> updateRecipe(Recipe recipe) async {
    final response = await http.put(
      Uri.parse("$recipeUrl/${recipe.id}"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(recipe.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to update recipe");
    }
  }

  Future<void> updateRecipeDetail(RecipeDetail detail) async {
    final response = await http.get(Uri.parse(detailUrl));

    if (response.statusCode != 200) {
      throw Exception("Failed to load recipe details");
    }

    final List data = jsonDecode(response.body);

    try {
      final existingDetail = data.firstWhere(
        (e) => e["recipeId"].toString() == detail.recipeId,
      );

      final detailId = existingDetail["id"];

      final updateResponse = await http.put(
        Uri.parse("$detailUrl/$detailId"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(detail.toJson()),
      );

      if (updateResponse.statusCode != 200) {
        throw Exception("Failed to update recipe detail");
      }
    } catch (_) {
      throw Exception("Recipe detail not found");
    }
  }

  Future<void> deleteRecipe(String id) async {
    final response = await http.delete(Uri.parse("$recipeUrl/$id"));

    if (response.statusCode != 200) {
      throw Exception("Failed to delete recipe");
    }
  }

  Future<void> deleteRecipeDetail(String recipeId) async {
    final response = await http.get(Uri.parse(detailUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      try {
        final detail = data.firstWhere(
          (e) => e["recipeId"].toString() == recipeId,
        );

        await http.delete(Uri.parse("$detailUrl/${detail["id"]}"));
      } catch (e) {
        throw Exception("Recipe detail not found");
      }
    }
  }
}
