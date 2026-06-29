import 'package:flutter/material.dart';
import 'package:project_uts/utils/app_colors.dart';
import 'package:project_uts/utils/app_text_styles.dart';
import 'package:project_uts/controllers/auth_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';

class NewEmailPage extends StatefulWidget {
  final String currentPassword;

  const NewEmailPage({super.key, required this.currentPassword});

  @override
  State<NewEmailPage> createState() => _NewEmailPageState();
}

class _NewEmailPageState extends State<NewEmailPage> {
  final TextEditingController emailController = TextEditingController();
  final AuthController authController = AuthController();

  @override
  void dispose() {
    emailController.dispose();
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
                    "New Email",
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
                  "Insert your new email",
                  style: AppTextStyles.twenty.copyWith(color: Colors.black54),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: emailController,

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.shade200,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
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
                    final email = emailController.text.trim();

                    if (email.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Email cannot be empty")),
                      );
                      return;
                    }

                    final emailRegex = RegExp(
                      r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$',
                    );

                    if (!emailRegex.hasMatch(email)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Invalid email format")),
                      );
                      return;
                    }

                    try {
                      await authController.changeEmail(
                        currentPassword: widget.currentPassword,
                        newEmail: email,
                      );

                      if (!context.mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Verification email sent to $email.\nPlease verify before logging in again.",
                          ),
                        ),
                      );

                      Navigator.popUntil(context, (route) => route.isFirst);
                    } on FirebaseAuthException catch (e) {
                      String message = e.message ?? "Failed to change email";

                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(message)));
                    } catch (e) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(e.toString())));
                    }

                    if (!context.mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Email updated successfully"),
                      ),
                    );

                    Navigator.popUntil(context, (route) => route.isFirst);
                  },

                  child: Text(
                    "Save",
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
