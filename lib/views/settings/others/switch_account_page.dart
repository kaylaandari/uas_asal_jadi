import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:project_uts/providers/user_provider.dart';
import 'package:project_uts/utils/app_colors.dart';
import 'package:project_uts/utils/app_text_styles.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:project_uts/providers/recipe_provider.dart';
import 'package:project_uts/views/profile/profile.dart';
import 'package:project_uts/views/auth/sign_in.dart';

class SwitchAccountPage extends StatefulWidget {
  const SwitchAccountPage({super.key});

  @override
  State<SwitchAccountPage> createState() => _SwitchAccountPageState();
}

class _SwitchAccountPageState extends State<SwitchAccountPage> {
  List<String> accounts = [];

  Future<void> switchAccount(String email) async {
    try {
      final userProvider = context.read<UserProvider>();
      final recipeProvider = context.read<RecipeProvider>();

      final password = await userProvider.getAccountPassword(email);

      if (password == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Password not found")));
        return;
      }

      await FirebaseAuth.instance.signOut();

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      await userProvider.loadUserData();

      await recipeProvider.loadRecipes();

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const Profile()),
        (route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to switch account\n$e")));
    }
  }

  @override
  void initState() {
    super.initState();
    loadAccounts();
  }

  Future<void> loadAccounts() async {
    final data = await context.read<UserProvider>().getLoggedAccounts();

    setState(() {
      accounts = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text(
          "Switch Account",
          style: AppTextStyles.twentytwo.copyWith(fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView(
        children: [
          ...accounts.map((email) {
            return ListTile(
              onTap: () {
                switchAccount(email);
              },

              leading: FutureBuilder<String>(
                future: context.read<UserProvider>().getProfileImageByEmail(
                  email,
                ),

                builder: (context, snapshot) {
                  return CircleAvatar(
                    radius: 22,
                    backgroundImage: AssetImage(
                      snapshot.data ?? "assets/images/default_profile.jpg",
                    ),
                  );
                },
              ),

              title: Text(email),

              subtitle: const Text("Tap to switch account"),

              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),

                onPressed: () async {
                  await context.read<UserProvider>().removeLoggedAccount(email);

                  loadAccounts();
                },
              ),
            );
          }),

          const Divider(),

          ListTile(
            leading: const CircleAvatar(child: Icon(Icons.add)),

            title: const Text("Add Account"),

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SignIn()),
              );
            },
          ),
        ],
      ),
    );
  }
}
