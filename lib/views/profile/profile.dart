import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:project_uts/models/recipe_model.dart';
import 'package:project_uts/providers/user_provider.dart';
import 'package:project_uts/views/home/homepage_all.dart';
import 'package:project_uts/views/add/add_new.dart';
import 'package:project_uts/views/saved/saved_recipe.dart';
import 'package:project_uts/views/recipe/recipe_details.dart';
import 'package:project_uts/views/settings/setting_page.dart';
import 'package:project_uts/utils/app_colors.dart';
import 'package:project_uts/utils/app_text_styles.dart';
import 'package:flutter/services.dart';
import 'package:project_uts/views/profile/edit_profile.dart';
import 'package:project_uts/views/profile/edit_recipe.dart';
import 'package:project_uts/controllers/recipe_controller.dart';
import 'package:project_uts/providers/recipe_provider.dart';
import 'package:project_uts/database/database_helper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:project_uts/widgets/recipe_image.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final RecipeController recipeController = RecipeController();
  int selectedTab = 0;
  List<Recipe> recentRecipes = [];

  Future<void> toggleLike(Recipe recipe) async {
    await context.read<RecipeProvider>().toggleLike(recipe.id);
  }

  Future<void> toggleSave(Recipe recipe) async {
    await context.read<RecipeProvider>().toggleSave(recipe.id);
  }

  void showShareProfile() {
    final userProvider = context.read<UserProvider>();

    final profileLink = "https://recipeapp.com/user/${userProvider.username}";

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage(userProvider.profileImage),
              ),

              const SizedBox(height: 15),

              Text(
                "@${userProvider.username}",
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
                child: Text(profileLink, textAlign: TextAlign.center),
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
                    await Clipboard.setData(ClipboardData(text: profileLink));

                    if (!context.mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Profile link copied")),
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
        );
      },
    );
  }

  Future<void> loadRecentRecipes() async {
    final userEmail = FirebaseAuth.instance.currentUser?.email ?? "";

    final data = await DatabaseHelper.getRecentRecipes(userEmail);

    final allRecipes = context.read<RecipeProvider>().recipes;

    setState(() {
      recentRecipes = data
          .map((e) {
            try {
              return allRecipes.firstWhere(
                (recipe) => recipe.id.toString() == e["id"].toString(),
              );
            } catch (_) {
              return null;
            }
          })
          .whereType<Recipe>()
          .toList();
    });
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<RecipeProvider>().refreshRecipes();

      if (!mounted) return;

      await loadRecentRecipes();
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;
    final username = currentUser?.displayName ?? "";
    final userProvider = context.watch<UserProvider>();
    final recipeProvider = context.watch<RecipeProvider>();
    final recipes = recipeProvider.getUserRecipes(username);
    final totalLikes = recipeProvider.getTotalLikes(username);
    final displayRecipes = selectedTab == 0 ? recipes : recentRecipes;

    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),

          child: Column(
            children: [
              const SizedBox(height: 10),

              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SettingsPage()),
                    );
                  },
                  child: Image.asset("assets/icons/setting.png", width: 40),
                ),
              ),

              const SizedBox(height: 10),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage(userProvider.profileImage),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          currentUser?.displayName ?? "User",
                          style: AppTextStyles.twenty.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Column(
                          children: [
                            Text(
                              "${recipes.length}",
                              style: AppTextStyles.eighteen.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              "Recipes",
                              style: AppTextStyles.fifteen.copyWith(
                                color: AppColors.black,
                              ),
                            ),
                          ],
                        ),

                        Column(
                          children: [
                            Text(
                              "$totalLikes",
                              style: AppTextStyles.eighteen.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              "Likes",
                              style: AppTextStyles.fifteen.copyWith(
                                color: AppColors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (userProvider.bioName.isNotEmpty)
                      Text(userProvider.bioName, style: AppTextStyles.fifteen),

                    if (userProvider.aboutMe.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(
                          userProvider.aboutMe,
                          style: AppTextStyles.fifteen.copyWith(
                            color: Colors.grey,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const EditProfilePage(),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.orangeOpacity,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(
                          child: Text(
                            "Edit Profile",
                            style: TextStyle(color: AppColors.white),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: GestureDetector(
                      onTap: showShareProfile,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.orangeOpacity,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(
                          child: Text(
                            "Share Profile",
                            style: TextStyle(color: AppColors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Container(height: 1, color: Colors.grey.shade300),

              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedTab = 0;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: selectedTab == 0
                                  ? AppColors.primary
                                  : Colors.transparent,
                              width: 3,
                            ),
                          ),
                        ),
                        child: Icon(
                          Icons.grid_on,
                          size: 28,
                          color: selectedTab == 0
                              ? AppColors.primary
                              : Colors.grey,
                        ),
                      ),
                    ),
                  ),

                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        await loadRecentRecipes();

                        setState(() {
                          selectedTab = 1;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: selectedTab == 1
                                  ? AppColors.primary
                                  : Colors.transparent,
                              width: 3,
                            ),
                          ),
                        ),
                        child: Icon(
                          Icons.history,
                          size: 28,
                          color: selectedTab == 1
                              ? AppColors.primary
                              : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              Container(height: 1, color: Colors.grey.shade300),

              const SizedBox(height: 10),

              Expanded(
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),

                  itemCount: displayRecipes.length,

                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.72,
                  ),

                  itemBuilder: (context, index) {
                    final recipe = displayRecipes[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => RecipeDetailPage(recipe: recipe),
                          ),
                        );
                      },

                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            SizedBox.expand(
                              child: recipeImage(
                                recipe.image,
                                fit: BoxFit.cover,
                              ),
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

                            if (selectedTab == 0 &&
                                recipe.user == (currentUser?.displayName ?? ""))
                              Positioned(
                                top: 0,
                                right: 0,
                                child: PopupMenuButton<String>(
                                  icon: const Icon(
                                    Icons.more_vert,
                                    color: Colors.white,
                                  ),

                                  onSelected: (value) async {
                                    if (value == "edit") {
                                      final detail = recipe.isUserRecipe
                                          ? await recipeController
                                                .getUserRecipeDetail(recipe.id)
                                          : await recipeController
                                                .getRecipeDetail(recipe.id);

                                      if (detail == null) return;

                                      if (!context.mounted) return;

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => EditRecipePage(
                                            recipe: recipe,
                                            detail: detail,
                                          ),
                                        ),
                                      );
                                    }

                                    if (value == "delete") {
                                      showDialog(
                                        context: context,
                                        builder: (_) => AlertDialog(
                                          title: Center(
                                            child: Text(
                                              "Delete Recipe",
                                              style: AppTextStyles.twentytwo
                                                  .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                            ),
                                          ),
                                          content: Text(
                                            "Are you sure you want to delete this recipe?",
                                            textAlign: TextAlign.center,
                                            style: AppTextStyles.eighteen,
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(context),
                                              child: const Text(
                                                "Cancel",
                                                style: TextStyle(
                                                  color: AppColors.red,
                                                ),
                                              ),
                                            ),
                                            TextButton(
                                              onPressed: () async {
                                                await context
                                                    .read<RecipeProvider>()
                                                    .removeRecipe(recipe.id);

                                                if (!context.mounted) return;

                                                Navigator.pop(context);

                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                      "Recipe deleted",
                                                    ),
                                                  ),
                                                );
                                              },
                                              child: const Text(
                                                "Delete",
                                                style: TextStyle(
                                                  color: AppColors.blue,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }
                                  },

                                  itemBuilder: (context) => [
                                    const PopupMenuItem(
                                      value: "edit",
                                      child: Row(
                                        children: [
                                          Icon(Icons.edit),
                                          SizedBox(width: 10),
                                          Text("Edit Recipe"),
                                        ],
                                      ),
                                    ),
                                    const PopupMenuItem(
                                      value: "delete",
                                      child: Row(
                                        children: [
                                          Icon(Icons.delete, color: Colors.red),
                                          SizedBox(width: 10),
                                          Text(
                                            "Delete Recipe",
                                            style: TextStyle(color: Colors.red),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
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
                                    ),

                                    const SizedBox(width: 3),

                                    Text("${recipe.likes}"),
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
                                  Expanded(
                                    child: Text(
                                      recipe.user,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: AppColors.white,
                                      ),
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
