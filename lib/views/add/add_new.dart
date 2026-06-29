import 'package:flutter/material.dart';
import 'package:project_uts/utils/app_colors.dart';
import 'package:project_uts/utils/app_text_styles.dart';
import 'package:project_uts/views/home/homepage_all.dart';
import 'package:project_uts/views/saved/saved_recipe.dart';
import 'package:project_uts/models/recipe_model.dart';
import 'package:project_uts/models/recipe_detail_model.dart';
import 'package:provider/provider.dart';
import 'package:project_uts/providers/user_provider.dart';
import 'package:project_uts/controllers/recipe_controller.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:project_uts/widgets/recipe_image.dart';
import 'package:project_uts/providers/recipe_provider.dart';

class AddNewRecipe extends StatefulWidget {
  const AddNewRecipe({super.key});

  @override
  State<AddNewRecipe> createState() => _AddNewRecipeState();
}

class _AddNewRecipeState extends State<AddNewRecipe> {
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController descCtrl = TextEditingController();
  final TextEditingController servingsCtrl = TextEditingController();
  final TextEditingController timeCtrl = TextEditingController();
  final TextEditingController caloriesCtrl = TextEditingController();
  final RecipeController recipeController = RecipeController();
  final ImagePicker picker = ImagePicker();

  final cloudinary = CloudinaryPublic(
    'dnmk0gnoz',
    'recipe_upload',
    cache: false,
  );

  String selectedImage = "";

  List<String> selectedCategories = [];

  final List<String> categories = [
    "breakfast",
    "healthy",
    "seafood",
    "beverage",
    "dessert",
  ];

  List<TextEditingController> ingredients = List.generate(
    3,
    (_) => TextEditingController(),
  );

  List<TextEditingController> steps = List.generate(
    3,
    (_) => TextEditingController(),
  );

  void showImagePicker() {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SizedBox(
          height: 180,
          child: Column(
            children: [
              const SizedBox(height: 20),

              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text("Choose from gallery"),
                onTap: () {
                  Navigator.pop(context);
                  pickAndUploadImage();
                },
              ),

              ListTile(
                leading: const Icon(Icons.close),
                title: const Text("Cancel"),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> pickAndUploadImage() async {
    try {
      final XFile? file = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (file == null) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Uploading image...")));

      CloudinaryResponse response = await cloudinary.uploadFile(
        CloudinaryFile.fromFile(
          file.path,
          resourceType: CloudinaryResourceType.Image,
        ),
      );

      setState(() {
        selectedImage = response.secureUrl;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Image uploaded successfully")),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Upload failed\n$e")));
    }
  }

  void addIngredient() {
    setState(() {
      ingredients.add(TextEditingController());
    });
  }

  void addStep() {
    setState(() {
      steps.add(TextEditingController());
    });
  }

  void clearIngredients() {
    setState(() {
      ingredients = List.generate(3, (_) => TextEditingController());
    });
  }

  void clearSteps() {
    setState(() {
      steps = List.generate(3, (_) => TextEditingController());
    });
  }

  Future<void> addPost() async {
    if (nameCtrl.text.trim().isEmpty ||
        descCtrl.text.trim().isEmpty ||
        servingsCtrl.text.trim().isEmpty ||
        timeCtrl.text.trim().isEmpty ||
        caloriesCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please complete all recipe information")),
      );
      return;
    }

    if (selectedCategories.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select at least one category")),
      );
      return;
    }

    if (selectedImage.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please upload recipe image")),
      );
      return;
    }

    final ingredientList = ingredients
        .map((e) => e.text.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final stepList = steps
        .map((e) => e.text.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    if (ingredientList.isEmpty || stepList.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ingredients and steps cannot be empty")),
      );
      return;
    }

    final newRecipe = Recipe(
      id: "",
      title: nameCtrl.text.trim(),
      image: selectedImage,
      categories: selectedCategories,
      user: context.read<UserProvider>().username,
      likes: 0,
      isUserRecipe: true,
    );

    final newDetail = RecipeDetail(
      recipeId: "",
      description: descCtrl.text.trim(),
      servings: int.tryParse(servingsCtrl.text) ?? 0,
      time: int.tryParse(timeCtrl.text) ?? 0,
      kcal: int.tryParse(caloriesCtrl.text) ?? 0,
      ingredients: ingredientList,
      steps: stepList,
    );

    await recipeController.addUserRecipe(newRecipe, newDetail);

    if (!mounted) return;

    await context.read<RecipeProvider>().refreshRecipes();

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Recipe added successfully")));

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomePageAll()),
      (route) => false,
    );
  }

  Widget buildInput(controller) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.orangeOpacity,
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: controller,
        style: AppTextStyles.fifteen.copyWith(fontWeight: FontWeight.bold),
        decoration: const InputDecoration(border: InputBorder.none),
      ),
    );
  }

  Widget buildCircleInput(TextEditingController controller) {
    return Container(
      width: 70,
      height: 70,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.orangeOpacity,
        shape: BoxShape.circle,
      ),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        textAlignVertical: TextAlignVertical.center,
        style: AppTextStyles.fifteen.copyWith(fontWeight: FontWeight.bold),
        decoration: const InputDecoration(border: InputBorder.none),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const HomePageAll()),
                      (route) => false,
                    ),
                    child: Image.asset(
                      "assets/icons/back_black.png",
                      width: 45,
                      height: 45,
                    ),
                  ),

                  Expanded(
                    child: Center(
                      child: Text(
                        "Add New Recipe",
                        style: AppTextStyles.title.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 40),
                ],
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: Consumer<UserProvider>(
                      builder: (_, userProvider, __) => recipeImage(
                        userProvider.profileImage,
                        width: 50,
                        height: 50,
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Text(
                    context.watch<UserProvider>().username,
                    style: AppTextStyles.seventeen.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              GestureDetector(
                onTap: showImagePicker,
                child: Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.grey.shade300,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        selectedImage.isEmpty
                            ? Image.asset(
                                "assets/images/default_add.jpg",
                                fit: BoxFit.cover,
                              )
                            : Image.network(selectedImage, fit: BoxFit.cover),

                        Container(color: Colors.black26),

                        const Center(
                          child: Icon(
                            Icons.photo_library,
                            color: Colors.white,
                            size: 45,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "Recipe Informations",
                style: AppTextStyles.twenty.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "Recipe Name",
                style: AppTextStyles.seventeen.copyWith(color: AppColors.black),
              ),
              const SizedBox(height: 5),
              buildInput(nameCtrl),

              Text(
                "Description",
                style: AppTextStyles.seventeen.copyWith(color: AppColors.black),
              ),
              const SizedBox(height: 10),
              buildInput(descCtrl),

              Text(
                "Category",
                style: AppTextStyles.seventeen.copyWith(color: AppColors.black),
              ),

              const SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: AppColors.orangeOpacity,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: categories.map((category) {
                    return CheckboxListTile(
                      value: selectedCategories.contains(category),

                      title: Text(
                        category,
                        style: AppTextStyles.fifteen.copyWith(
                          color: AppColors.black,
                        ),
                      ),

                      onChanged: (value) {
                        setState(() {
                          if (value!) {
                            selectedCategories.add(category);
                          } else {
                            selectedCategories.remove(category);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text(
                        "Servings",
                        style: AppTextStyles.seventeen.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 5),
                      buildCircleInput(servingsCtrl),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "Time",
                        style: AppTextStyles.seventeen.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 5),
                      buildCircleInput(timeCtrl),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "Calories",
                        style: AppTextStyles.seventeen.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 5),
                      buildCircleInput(caloriesCtrl),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Ingredients",
                    style: AppTextStyles.twenty.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: clearIngredients,
                        icon: Image.asset("assets/icons/trash.png", width: 25),
                      ),
                      IconButton(
                        onPressed: addIngredient,
                        icon: Image.asset(
                          "assets/icons/add_new.png",
                          width: 25,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Column(children: ingredients.map((c) => buildInput(c)).toList()),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Steps",
                    style: AppTextStyles.twenty.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: clearSteps,
                        icon: Image.asset("assets/icons/trash.png", width: 25),
                      ),
                      IconButton(
                        onPressed: addStep,
                        icon: Image.asset(
                          "assets/icons/add_new.png",
                          width: 25,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Column(children: steps.map((c) => buildInput(c)).toList()),

              const SizedBox(height: 30),

              GestureDetector(
                onTap: addPost,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text(
                      "Add Post",
                      style: AppTextStyles.eighteen.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 60),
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
            Image.asset("assets/icons/add_navbar_selected.png", width: 50),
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
