import 'package:flutter/material.dart';
import 'package:project_uts/views/home/homepage_all.dart';
import 'package:project_uts/widgets/email_sent_dialog.dart';
import 'package:project_uts/utils/app_colors.dart';
import 'package:project_uts/utils/app_text_styles.dart';
import 'sign_up.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:project_uts/providers/user_provider.dart';
import 'package:provider/provider.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool hidePassword = true;
  bool isLoading = false;

  Future<void> signIn() async {
    try {
      setState(() {
        isLoading = true;
      });

      if (emailController.text.isEmpty || passwordController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("All fields must be filled")),
        );
        return;
      }

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      await context.read<UserProvider>().saveLoggedAccount(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      await context.read<UserProvider>().loadUserData();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePageAll()),
      );
    } on FirebaseAuthException catch (e) {
      String message;

      switch (e.code) {
        case "user-not-found":
          message = "No user found with this email";
          break;

        case "wrong-password":
          message = "Incorrect password";
          break;

        case "invalid-email":
          message = "Invalid email";
          break;

        case "invalid-credential":
          message = "Invalid email or password";
          break;

        default:
          message = e.message ?? "Login failed";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),

          child: Column(
            children: [
              const SizedBox(height: 10),

              Align(
                alignment: Alignment.topLeft,
                child: Image.asset(
                  "assets/icons/logo.png",
                  width: 70,
                  height: 70,
                ),
              ),

              const Spacer(),

              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFE9E9E9),
                  borderRadius: BorderRadius.circular(30),
                ),

                child: TextField(
                  controller: emailController,
                  textAlignVertical: TextAlignVertical.center,

                  decoration: const InputDecoration(
                    hintText: "example@gmail.com",
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 18,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFE9E9E9),
                  borderRadius: BorderRadius.circular(30),
                ),

                child: TextField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  textAlignVertical: TextAlignVertical.center,

                  decoration: InputDecoration(
                    hintText: "1!^&*(!&",
                    border: InputBorder.none,

                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 18,
                    ),

                    suffixIcon: IconButton(
                      icon: Image.asset(
                        hidePassword
                            ? "assets/icons/hide.png"
                            : "assets/icons/unhide.png",
                        width: 24,
                        height: 24,
                      ),
                      onPressed: () {
                        setState(() {
                          hidePassword = !hidePassword;
                        });
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0.5,
                  ),

                  onPressed: isLoading ? null : signIn,

                  child: isLoading
                      ? const CircularProgressIndicator(color: AppColors.white)
                      : Text(
                          "Sign In",
                          style: AppTextStyles.twenty.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 16),

              TextButton(
                onPressed: () async {
                  if (emailController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please enter your email first"),
                      ),
                    );
                    return;
                  }

                  try {
                    await FirebaseAuth.instance.sendPasswordResetEmail(
                      email: emailController.text.trim(),
                    );

                    if (!context.mounted) return;

                    showDialog(
                      context: context,
                      builder: (_) => EmailSentDialog(
                        email: emailController.text.trim(),
                        nextPage: const SignIn(),
                      ),
                    );
                  } on FirebaseAuthException catch (e) {
                    String message = e.message ?? "Failed to send reset email";

                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(message)));
                  }
                },

                child: Text(
                  "Forgot Password?",
                  style: AppTextStyles.twenty.copyWith(
                    color: AppColors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: AppTextStyles.eighteen.copyWith(
                      color: AppColors.black,
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      try {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignUp(),
                          ),
                        );
                      } catch (e) {}
                    },

                    child: Text(
                      "Sign Up",
                      style: AppTextStyles.eighteen.copyWith(
                        color: AppColors.green,
                      ),
                    ),
                  ),
                ],
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
