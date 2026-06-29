import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:project_uts/providers/user_provider.dart';
import 'package:project_uts/utils/app_colors.dart';
import 'package:project_uts/utils/app_text_styles.dart';

class ChangeProfilePicture extends StatefulWidget {
  const ChangeProfilePicture({super.key});

  @override
  State<ChangeProfilePicture> createState() => _ChangeProfilePictureState();
}

class _ChangeProfilePictureState extends State<ChangeProfilePicture> {
  final List<String> avatars = [
    "assets/images/ava_choice1.png",
    "assets/images/ava_choice2.png",
    "assets/images/ava_choice3.png",
    "assets/images/ava_choice4.png",
    "assets/images/ava_choice5.png",
  ];

  String? selectedAvatar;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (selectedAvatar == null) {
      selectedAvatar = context.read<UserProvider>().profileImage;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Image.asset(
                      "assets/icons/back_black.png",
                      width: 45,
                      height: 45,
                    ),
                  ),

                  const Spacer(),

                  Text(
                    "Change Profile Picture",
                    style: AppTextStyles.twenty.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  const SizedBox(width: 45),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              height: 250,
              color: Colors.grey.shade100,
              child: Center(
                child: CircleAvatar(
                  radius: 90,
                  backgroundImage: AssetImage(
                    selectedAvatar ?? "assets/icons/profile.png",
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Choose Profile Picture",
                  style: AppTextStyles.eighteen.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.builder(
                  itemCount: avatars.length,

                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                  ),

                  itemBuilder: (context, index) {
                    final avatar = avatars[index];

                    final isSelected = selectedAvatar == avatar;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedAvatar = avatar;
                        });
                      },

                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),

                          border: Border.all(
                            color: isSelected
                                ? AppColors.primary
                                : Colors.grey.shade300,
                            width: isSelected ? 3 : 1,
                          ),
                        ),

                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(avatar, fit: BoxFit.cover),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 25),
              child: SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),

                  onPressed: () async {
                    if (selectedAvatar == null) return;

                    await context.read<UserProvider>().changeProfileImage(
                      selectedAvatar!,
                    );

                    if (!context.mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Profile picture updated")),
                    );

                    Navigator.pop(context);
                  },

                  child: Text(
                    "Save",
                    style: AppTextStyles.eighteen.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
