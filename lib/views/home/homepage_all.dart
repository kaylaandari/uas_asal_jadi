import 'package:flutter/material.dart';
import 'package:project_uts/views/saved/saved_recipe.dart';
import 'package:project_uts/utils/app_colors.dart';
import 'package:project_uts/utils/app_text_styles.dart';
import 'package:project_uts/data/category_data.dart';
import 'package:project_uts/views/profile/profile.dart';
import 'package:project_uts/views/search/search_overlay.dart';
import 'package:project_uts/models/recipe_model.dart';
import 'package:project_uts/views/add/add_new.dart';
import 'package:project_uts/views/recipe/recipe_details.dart';
import 'package:provider/provider.dart';
import 'package:project_uts/providers/user_provider.dart';
import 'package:project_uts/providers/recipe_provider.dart';
import 'package:project_uts/widgets/recipe_image.dart';

class HomePageAll extends StatefulWidget {
  const HomePageAll({super.key});

  @override
  State<HomePageAll> createState() => _HomePageAllState();
}

class _HomePageAllState extends State<HomePageAll> {
  String selectedCategory = "all";

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<RecipeProvider>().loadRecipes();
    });
  }

  void showSearchOverlay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return SearchOverlay(recipes: context.read<RecipeProvider>().recipes);
      },
    );
  }

  Future<void> toggleLike(Recipe recipe) async {
    await context.read<RecipeProvider>().toggleLike(recipe.id);
  }

  void toggleSave(Recipe recipe) {
    context.read<RecipeProvider>().toggleSave(recipe.id);
  }

  @override
  Widget build(BuildContext context) {
    final categories = CategoryData.categories;
    final recipeProvider = context.watch<RecipeProvider>();
    final recipes = recipeProvider.recipes;

    final data = selectedCategory == "all"
        ? recipes
        : recipes.where((r) {
            return r.categories
                .map((e) => e.toLowerCase())
                .contains(selectedCategory.toLowerCase());
          }).toList();

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        "assets/icons/logo.png",
                        width: 70,
                        height: 70,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const Profile()),
                          );
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Consumer<UserProvider>(
                            builder: (context, userProvider, child) {
                              return Image.asset(
                                userProvider.profileImage,
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  Text(
                    "Hello Chef! What are we\nmaking today?",
                    style: AppTextStyles.twenty.copyWith(
                      fontWeight: FontWeight.bold,
                      height: 1.3,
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
                      hintStyle: AppTextStyles.twenty.copyWith(
                        color: Colors.grey,
                      ),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Image.asset(
                          "assets/icons/search.png",
                          width: 24,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    height: 110,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 40),
                      itemBuilder: (context, index) {
                        final cat = categories[index];
                        final isSelected = selectedCategory == cat["name"];

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedCategory = cat["name"]!;
                            });
                          },
                          child: Column(
                            children: [
                              Image.asset(
                                isSelected
                                    ? cat["icon_selected"]!
                                    : cat["icon"]!,
                                width: 55,
                                height: 55,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                cat["name"]!,
                                style: AppTextStyles.seventeen,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: recipes.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : GridView.builder(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: data.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 0.72,
                          ),
                      itemBuilder: (context, index) {
                        final recipe = data[index];

                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    RecipeDetailPage(recipe: recipe),
                              ),
                            );
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                recipeImage(recipe.image, fit: BoxFit.cover),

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
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Image.asset(
                                          "assets/icons/likes_count.png",
                                          width: 15,
                                          height: 15,
                                        ),
                                        Text(
                                          "${recipe.likes}",
                                          style: AppTextStyles.nine,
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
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
                                            onTap: () => toggleLike(recipe),
                                            child: Image.asset(
                                              recipe.isLiked
                                                  ? "assets/icons/like.png"
                                                  : "assets/icons/unlike.png",
                                              width: 25,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          GestureDetector(
                                            onTap: () => toggleSave(recipe),
                                            child: Image.asset(
                                              recipe.isSaved
                                                  ? "assets/icons/save.png"
                                                  : "assets/icons/unsave.png",
                                              width: 25,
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
                        );
                      },
                    ),
            ),
          ],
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
            Image.asset("assets/icons/home_navbar_selected.png", width: 50),

            GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const AddNewRecipe()),
                );
              },
              child: Image.asset("assets/icons/add_navbar.png", width: 50),
            ),

            GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const SavedRecipes()),
                );
              },
              child: Image.asset("assets/icons/saved.png", width: 50),
            ),
          ],
        ),
      ),
    );
  }
}
