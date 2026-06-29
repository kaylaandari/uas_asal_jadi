import 'package:flutter/material.dart';
import 'package:project_uts/utils/app_colors.dart';
import 'package:project_uts/utils/app_text_styles.dart';
import 'package:project_uts/views/settings/account/new_pass.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final TextEditingController passwordController = TextEditingController();

  bool obscureText = true;

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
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

                  const Spacer(),

                  Text(
                    "Change Password",
                    style: AppTextStyles.twentytwo.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),
                ],
              ),

              const SizedBox(height: 150),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Insert your current password",
                  style: AppTextStyles.twenty.copyWith(color: Colors.black54),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: passwordController,
                obscureText: obscureText,

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.shade200,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),

                  suffixIcon: IconButton(
                    icon: Icon(
                      obscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),

                    onPressed: () {
                      setState(() {
                        obscureText = !obscureText;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 25),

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
                    final password = passwordController.text.trim();

                    if (password.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Password cannot be empty"),
                        ),
                      );
                      return;
                    }

                    try {
                      final user = FirebaseAuth.instance.currentUser;

                      if (user == null) return;

                      final credential = EmailAuthProvider.credential(
                        email: user.email!,
                        password: password,
                      );

                      await user.reauthenticateWithCredential(credential);

                      if (!mounted) return;

                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const NewPassPage()),
                      );
                    } on FirebaseAuthException catch (_) {
                      if (!mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Current password is incorrect"),
                        ),
                      );
                    }
                  },

                  child: Text(
                    "Submit",
                    style: AppTextStyles.twenty.copyWith(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
