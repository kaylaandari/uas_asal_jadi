import 'package:flutter/material.dart';
import 'package:project_uts/models/recipe_model.dart';
import 'package:project_uts/utils/app_colors.dart';
import 'package:project_uts/utils/app_text_styles.dart';
import 'package:flutter/services.dart';
import 'package:project_uts/widgets/recipe_image.dart';
import 'package:project_uts/providers/recipe_detail_provider.dart';
import 'package:provider/provider.dart';

class RecipeDetailPage extends StatefulWidget {
  final Recipe recipe;

  const RecipeDetailPage({super.key, required this.recipe});

  @override
  State<RecipeDetailPage> createState() => _RecipeDetailPageState();
}

class _RecipeDetailPageState extends State<RecipeDetailPage> {
  void showShareRecipe() {
    final slug = widget.recipe.title
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9 ]'), '')
        .replaceAll(' ', '-');

    final recipeLink = "https://recipeapp.com/recipe/$slug";

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(25),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: recipeImage(
                    widget.recipe.image,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  widget.recipe.title,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.twenty.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(recipeLink, textAlign: TextAlign.center),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () async {
                      await Clipboard.setData(ClipboardData(text: recipeLink));

                      if (!context.mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Recipe link copied")),
                      );
                    },
                    child: Text(
                      "Copy Link",
                      style: AppTextStyles.eighteen.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<RecipeDetailProvider>().loadDetail(widget.recipe);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<RecipeDetailProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading || provider.detail == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final detail = provider.detail!;

        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              SizedBox(
                height: 430,
                width: double.infinity,
                child: recipeImage(widget.recipe.image, fit: BoxFit.cover),
              ),

              Positioned(
                top: 50,
                left: 15,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Image.asset(
                    "assets/icons/back_white.png",
                    width: 45,
                    height: 45,
                  ),
                ),
              ),

              Positioned(
                top: 50,
                right: 15,
                child: GestureDetector(
                  onTap: showShareRecipe,
                  child: Image.asset(
                    "assets/icons/share.png",
                    width: 40,
                    height: 40,
                  ),
                ),
              ),

              DraggableScrollableSheet(
                initialChildSize: 0.65,
                minChildSize: 0.65,
                maxChildSize: 0.95,
                builder: (_, controller) {
                  return Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                    ),
                    child: Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 15),
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),

                        const SizedBox(height: 20),

                        Expanded(
                          child: ListView(
                            controller: controller,
                            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                            children: [
                              Text(
                                widget.recipe.title,
                                style: AppTextStyles.title.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                detail.description,
                                style: AppTextStyles.eighteen.copyWith(
                                  color: Colors.black87,
                                  height: 1.4,
                                ),
                              ),

                              const SizedBox(height: 20),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  infoBox(
                                    "assets/icons/servings.png",
                                    "Servings",
                                    "${detail.servings}",
                                  ),

                                  const SizedBox(width: 10),

                                  infoBox(
                                    "assets/icons/time.png",
                                    "Mins",
                                    "${detail.time}",
                                  ),

                                  const SizedBox(width: 10),

                                  infoBox(
                                    "assets/icons/calories.png",
                                    "Kcal",
                                    "${detail.kcal}",
                                  ),
                                ],
                              ),

                              const SizedBox(height: 25),

                              Text(
                                "Ingredients",
                                style: AppTextStyles.twentytwo.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 10),

                              ...detail.ingredients.map(
                                (e) => Padding(
                                  padding: const EdgeInsets.only(bottom: 6),
                                  child: Text(
                                    " • $e",
                                    style: AppTextStyles.eighteen.copyWith(
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 25),

                              Text(
                                "Steps",
                                style: AppTextStyles.twentytwo.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 10),

                              ...detail.steps.asMap().entries.map(
                                (e) => Padding(
                                  padding: const EdgeInsets.only(bottom: 14),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 28,
                                        height: 28,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: AppColors.primary,
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        child: Text(
                                          "${e.key + 1}",
                                          style: AppTextStyles.eighteen
                                              .copyWith(
                                                color: AppColors.white,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ),

                                      const SizedBox(width: 15),

                                      Expanded(
                                        child: Text(
                                          e.value,
                                          style: AppTextStyles.eighteen
                                              .copyWith(height: 1.5),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget infoBox(String icon, String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      constraints: const BoxConstraints(minWidth: 105),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
            ),
            child: Image.asset(icon, width: 25, height: 25),
          ),

          const SizedBox(width: 10),

          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                value,
                style: AppTextStyles.seventeen.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                title,
                style: AppTextStyles.fifteen.copyWith(color: AppColors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
