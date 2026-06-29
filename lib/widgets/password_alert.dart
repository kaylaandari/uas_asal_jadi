import 'package:flutter/material.dart';
import 'package:project_uts/views/auth/sign_up.dart';
import 'package:project_uts/utils/app_colors.dart';
import 'package:project_uts/utils/app_text_styles.dart';

class PasswordAlert extends StatelessWidget {
  const PasswordAlert({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Password must have at least 8 characters",
              textAlign: TextAlign.center,
              style: AppTextStyles.eighteen.copyWith(color: AppColors.black),
            ),

            const SizedBox(height: 30),
            const Divider(height: 1),

            InkWell(
              onTap: () {
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignUp()),
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),

                child: SizedBox(
                  width: double.infinity,
                  child: Text(
                    "OK",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.fifteen.copyWith(
                      color: AppColors.blue,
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
