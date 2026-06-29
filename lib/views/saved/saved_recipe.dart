import 'package:flutter/material.dart';
import 'package:project_uts/utils/app_colors.dart';
import 'package:project_uts/utils/app_text_styles.dart';
import 'package:project_uts/models/recipe_model.dart';
import 'package:project_uts/views/home/homepage_all.dart';
import 'package:project_uts/views/search/search_overlay.dart';
import 'package:project_uts/views/add/add_new.dart';
import 'package:project_uts/views/recipe/recipe_details.dart';
import 'package:project_uts/providers/recipe_provider.dart';
import 'package:provider/provider.dart';
import 'package:project_uts/widgets/recipe_image.dart';

class SavedRecipes extends StatefulWidget {
  const SavedRecipes({super.key});

  @override
  State<SavedRecipes> createState() => _SavedRecipesState();
}

class _SavedRecipesState extends State<SavedRecipes> {
  bool isGrid = true;

  List<Recipe> get savedRecipes {
    return context
        .read<RecipeProvider>()
        .recipes
        .where((e) => e.isSaved)
        .toList();
  }

  void showSearchOverlay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return SearchOverlay(recipes: savedRecipes, isSavedPage: true);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final recipeProvider = context.watch<RecipeProvider>();

    final savedRecipes = recipeProvider.recipes
        .where((e) => e.isSaved)
        .toList();

    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),

          child: Column(
            children: [
              const SizedBox(height: 10),

              Center(
                child: Text(
                  "Saved Recipes",
                  style: AppTextStyles.title.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              TextField(
                readOnly: true,
                onTap: showSearchOverlay,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFFF2F2F2),
                  hintText: "Search for recipes",
                  hintStyle: AppTextStyles.twenty.copyWith(color: Colors.grey),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Image.asset("assets/icons/search.png", width: 24),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isGrid = !isGrid;
                      });
                    },
                    child: Image.asset(
                      isGrid
                          ? "assets/icons/list.png"
                          : "assets/icons/cards.png",
                      width: 30,
                      height: 30,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Expanded(
                child: savedRecipes.isEmpty
                    ? Center(
                        child: Text(
                          "No saved recipes",
                          style: AppTextStyles.twenty.copyWith(
                            color: AppColors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    : isGrid
                    ? buildGrid()
                    : buildList(),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.08),
              blurRadius: 10,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const HomePageAll()),
                  (route) => false,
                );
              },
              child: Image.asset("assets/icons/home_navbar.png", width: 50),
            ),

            GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const AddNewRecipe()),
                );
              },
              child: Image.asset("assets/icons/add_navbar.png", width: 50),
            ),

            Image.asset("assets/icons/saved_navbar_selected.png", width: 50),
          ],
        ),
      ),
    );
  }

  Widget buildGrid() {
    return GridView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: savedRecipes.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.72,
      ),
      itemBuilder: (context, index) {
        final recipe = savedRecipes[index];

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RecipeDetailPage(recipe: recipe),
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: recipeImage(recipe.image, fit: BoxFit.cover),
                  ),

                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.black.withValues(alpha: 0.6),
                          Colors.transparent,
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.center,
                      ),
                    ),
                  ),

                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      color: AppColors.primary,
                      child: Text(
                        recipe.title,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.fifteen.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 45,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/icons/likes_count.png",
                            width: 15,
                            height: 15,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            "${recipe.likes}",
                            style: AppTextStyles.nine.copyWith(
                              color: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 10,
                    left: 10,
                    right: 10,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          recipe.user,
                          style: AppTextStyles.fifteen.copyWith(
                            color: AppColors.white,
                          ),
                        ),

                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                context.read<RecipeProvider>().toggleLike(
                                  recipe.id,
                                );
                              },
                              child: Image.asset(
                                recipe.isLiked
                                    ? "assets/icons/like.png"
                                    : "assets/icons/unlike.png",
                                width: 25,
                                height: 25,
                              ),
                            ),

                            const SizedBox(width: 10),

                            GestureDetector(
                              onTap: () {
                                context.read<RecipeProvider>().toggleSave(
                                  recipe.id,
                                );
                              },
                              child: Image.asset(
                                "assets/icons/save.png",
                                width: 25,
                                height: 25,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildList() {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: savedRecipes.length,
      itemBuilder: (context, index) {
        final recipe = savedRecipes[index];

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RecipeDetailPage(recipe: recipe),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.orangeOpacity,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: recipeImage(recipe.image, width: 90, height: 90),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  recipe.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.fifteen.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/icons/likes_count.png",
                                      width: 14,
                                      height: 14,
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      "${recipe.likes}",
                                      style: AppTextStyles.nine.copyWith(
                                        color: AppColors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 5),

                          Text(
                            "by ${recipe.user}",
                            style: AppTextStyles.twelve.copyWith(
                              color: AppColors.black,
                            ),
                          ),

                          const SizedBox(height: 6),
                        ],
                      ),
                    ),
                  ],
                ),

                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () {
                      context.read<RecipeProvider>().toggleSave(recipe.id);
                    },
                    child: Image.asset(
                      "assets/icons/save.png",
                      width: 25,
                      height: 25,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
