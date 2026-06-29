import 'package:flutter/material.dart';
import 'package:project_uts/views/profile/profile.dart';
import 'package:project_uts/utils/app_text_styles.dart';
import 'package:project_uts/utils/app_colors.dart';
import 'package:project_uts/views/auth/sign_landing.dart';
import 'others/info_overlays.dart';
import 'others/info_content.dart';
import 'package:project_uts/views/settings/account/change_profile_picture.dart';
import 'account/change_username.dart';
import 'package:project_uts/views/settings/account/change_password.dart';
import 'package:project_uts/views/settings/account/change_email.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'others/switch_account_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  Future<void> _logout(BuildContext context) async {
    try {
      await FirebaseAuth.instance.signOut();

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const SignLandingPage()),
        (route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Logout failed: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const Profile()),
                      (route) => false,
                    ),
                    child: Image.asset(
                      "assets/icons/back_black.png",
                      width: 45,
                      height: 45,
                    ),
                  ),

                  const Spacer(),

                  Text(
                    "Settings",
                    style: AppTextStyles.title.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  const SizedBox(width: 45),
                ],
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView(
                children: [
                  _sectionTitle("Account"),

                  const SizedBox(height: 15),

                  _item(context, "Change Profile Picture", () {
                    _push(context, const ChangeProfilePicture());
                  }),

                  _item(context, "Change Username", () {
                    _push(context, const ChangeUsernamePage());
                  }),

                  _item(context, "Change Password", () {
                    _push(context, const ChangePasswordPage());
                  }),

                  _item(context, "Change Email", () {
                    _push(context, const ChangeEmailPage());
                  }),

                  const SizedBox(height: 20),

                  _sectionTitle("Others"),

                  const SizedBox(height: 15),

                  _item(context, "Privacy Policy", () {
                    showInfoOverlay(
                      context,
                      title: "Privacy Policy",
                      content: privacyPolicyContent(),
                    );
                  }),

                  _item(context, "Terms & Conditions", () {
                    showInfoOverlay(
                      context,
                      title: "Terms & Conditions",
                      content: termsContent(),
                    );
                  }),

                  _item(context, "About Us", () {
                    showInfoOverlay(
                      context,
                      title: "About Us",
                      content: aboutContent(),
                    );
                  }),

                  _item(context, "Switch Account", () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SwitchAccountPage(),
                      ),
                    );
                  }),

                  _item(
                    context,
                    "Log out",
                    () => _logout(context),
                    isLogout: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 5),
      child: Text(
        text,
        style: AppTextStyles.eighteen.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _item(
    BuildContext context,
    String text,
    VoidCallback onTap, {
    bool isLogout = false,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                text,
                style: AppTextStyles.eighteen.copyWith(
                  color: isLogout ? AppColors.red : AppColors.black,
                ),
              ),
            ),
          ),
        ),
        Divider(height: 1, color: Colors.grey.shade300),
      ],
    );
  }

  void _push(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  void showInfoOverlay(
    BuildContext context, {
    required String title,
    required Widget content,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: true,
      enableDrag: true,
      builder: (_) => InfoOverlay(title: title, content: content),
    );
  }
}
