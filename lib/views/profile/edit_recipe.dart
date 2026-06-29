import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:project_uts/models/recipe_model.dart';
import 'package:project_uts/models/recipe_detail_model.dart';
import 'package:project_uts/utils/app_colors.dart';
import 'package:project_uts/utils/app_text_styles.dart';
import 'package:project_uts/views/recipe/recipe_details.dart';
import 'package:project_uts/repositories/recipe_repository.dart';
import 'package:project_uts/providers/recipe_provider.dart';

class EditRecipePage extends StatefulWidget {
  final Recipe recipe;
  final RecipeDetail detail;

  const EditRecipePage({super.key, required this.recipe, required this.detail});

  @override
  State<EditRecipePage> createState() => _EditRecipePageState();
}

class _EditRecipePageState extends State<EditRecipePage> {
  final RecipeRepository repository = RecipeRepository();
  late TextEditingController titleController;
  late TextEditingController descriptionController;

  late TextEditingController servingsController;
  late TextEditingController timeController;
  late TextEditingController kcalController;

  List<TextEditingController> ingredientControllers = [];
  List<TextEditingController> stepControllers = [];

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(text: widget.recipe.title);
    descriptionController = TextEditingController(
      text: widget.detail.description,
    );
    servingsController = TextEditingController(
      text: widget.detail.servings.toString(),
    );
    timeController = TextEditingController(text: widget.detail.time.toString());
    kcalController = TextEditingController(text: widget.detail.kcal.toString());

    for (var item in widget.detail.ingredients) {
      ingredientControllers.add(TextEditingController(text: item));
    }

    for (var step in widget.detail.steps) {
      stepControllers.add(TextEditingController(text: step));
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();

    servingsController.dispose();
    timeController.dispose();
    kcalController.dispose();

    for (var controller in ingredientControllers) {
      controller.dispose();
    }

    for (var controller in stepControllers) {
      controller.dispose();
    }

    super.dispose();
  }

  Future<void> saveRecipe() async {
    if (titleController.text.trim().isEmpty ||
        descriptionController.text.trim().isEmpty ||
        servingsController.text.trim().isEmpty ||
        timeController.text.trim().isEmpty ||
        kcalController.text.trim().isEmpty ||
        ingredientControllers.isEmpty ||
        stepControllers.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("All fields must be filled")),
      );
      return;
    }

    widget.recipe.title = titleController.text.trim();

    widget.detail.description = descriptionController.text.trim();

    widget.detail.servings = int.tryParse(servingsController.text.trim()) ?? 0;

    widget.detail.time = int.tryParse(timeController.text.trim()) ?? 0;

    widget.detail.kcal = int.tryParse(kcalController.text.trim()) ?? 0;

    widget.detail.ingredients = ingredientControllers
        .map((e) => e.text.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    widget.detail.steps = stepControllers
        .map((e) => e.text.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    await repository.updateRecipe(widget.recipe, widget.detail);

    if (!mounted) return;

    await context.read<RecipeProvider>().refreshRecipes();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Recipe updated successfully")),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => RecipeDetailPage(recipe: widget.recipe),
      ),
    );
  }

  Widget buildField({
    required String title,
    required TextEditingController controller,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.eighteen.copyWith(fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,

          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey.shade200,

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),

          child: Column(
            children: [
              const SizedBox(height: 10),

              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const CircleAvatar(
                      backgroundColor: Colors.black,
                      child: Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),

                  Expanded(
                    child: Center(
                      child: Text(
                        "Edit Recipe",
                        style: AppTextStyles.twentytwo.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 40, height: 40),
                ],
              ),

              const SizedBox(height: 20),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      buildField(
                        title: "Recipe Name",
                        controller: titleController,
                      ),

                      const SizedBox(height: 20),

                      buildField(
                        title: "Description",
                        controller: descriptionController,
                        maxLines: 4,
                      ),

                      const SizedBox(height: 20),

                      buildField(
                        title: "Servings",
                        controller: servingsController,
                        keyboardType: TextInputType.number,
                      ),

                      const SizedBox(height: 20),

                      buildField(
                        title: "Cooking Time (Minutes)",
                        controller: timeController,
                        keyboardType: TextInputType.number,
                      ),

                      const SizedBox(height: 20),

                      buildField(
                        title: "Calories",
                        controller: kcalController,
                        keyboardType: TextInputType.number,
                      ),

                      const SizedBox(height: 20),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Ingredients",
                          style: AppTextStyles.eighteen.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Column(
                        children: [
                          ...ingredientControllers.asMap().entries.map((entry) {
                            final index = entry.key;
                            final controller = entry.value;

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),

                              child: Row(
                                children: [
                                  Expanded(
                                    child: TextField(controller: controller),
                                  ),

                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete,
                                      color: AppColors.primary,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        ingredientControllers.removeAt(index);
                                      });
                                    },
                                  ),
                                ],
                              ),
                            );
                          }),

                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                ingredientControllers.add(
                                  TextEditingController(),
                                );
                              });
                            },
                            child: const Text("Add Ingredient"),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      const SizedBox(height: 25),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Steps",
                          style: AppTextStyles.eighteen.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Column(
                        children: [
                          ...stepControllers.asMap().entries.map((entry) {
                            final index = entry.key;
                            final controller = entry.value;

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),

                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 15),
                                    child: Text("${index + 1}."),
                                  ),

                                  const SizedBox(width: 10),

                                  Expanded(
                                    child: TextField(
                                      controller: controller,
                                      maxLines: 2,
                                    ),
                                  ),

                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete,
                                      color: AppColors.primary,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        stepControllers.removeAt(index);
                                      });
                                    },
                                  ),
                                ],
                              ),
                            );
                          }),

                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                stepControllers.add(TextEditingController());
                              });
                            },
                            child: const Text("Add Steps"),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),

              SizedBox(
                width: double.infinity,
                height: 60,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),

                  onPressed: saveRecipe,

                  child: Text(
                    "Save Changes",
                    style: AppTextStyles.twenty.copyWith(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
