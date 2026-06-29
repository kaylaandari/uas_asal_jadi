import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:project_uts/providers/user_provider.dart';
import 'package:project_uts/views/settings/account/change_profile_picture.dart';
import 'package:project_uts/utils/app_colors.dart';
import 'package:project_uts/utils/app_text_styles.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final TextEditingController bioController = TextEditingController();

  final TextEditingController aboutController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final userProvider = context.read<UserProvider>();

    bioController.text = userProvider.bioName;
    aboutController.text = userProvider.aboutMe;
  }

  @override
  void dispose() {
    bioController.dispose();
    aboutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();

    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: SingleChildScrollView(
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
                          "Edit Profile",
                          style: AppTextStyles.twentytwo.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 40, height: 40),
                  ],
                ),

                const SizedBox(height: 30),

                CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage(userProvider.profileImage),
                ),

                const SizedBox(height: 15),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ChangeProfilePicture(),
                      ),
                    );
                  },

                  child: const Text("Change Picture"),
                ),

                const SizedBox(height: 30),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Name", style: AppTextStyles.eighteen),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: bioController,

                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.shade200,

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text("About", style: AppTextStyles.eighteen),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: aboutController,
                  maxLines: 4,

                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.shade200,

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  height: 60,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),

                    onPressed: () async {
                      await userProvider.changeBioName(
                        bioController.text.trim(),
                      );

                      await userProvider.changeAboutMe(
                        aboutController.text.trim(),
                      );

                      if (!context.mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Profile updated successfully"),
                        ),
                      );

                      Navigator.pop(context);
                    },

                    child: Text(
                      "Save",
                      style: AppTextStyles.twenty.copyWith(color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
