import 'package:flutter/material.dart';
import 'package:project_uts/utils/app_text_styles.dart';
import 'package:project_uts/utils/app_colors.dart';

class ComingSoon extends StatelessWidget {
  final String title;

  const ComingSoon({super.key, required this.title});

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
                    onTap: () => Navigator.pop(context),
                    child: Image.asset(
                      "assets/icons/back_black.png",
                      width: 45,
                      height: 45,
                    ),
                  ),

                  const Spacer(),

                  Text(
                    title,
                    style: AppTextStyles.title.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  const SizedBox(width: 45),
                ],
              ),
            ),

            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.build_rounded,
                      size: 70,
                      color: AppColors.primary,
                    ),

                    const SizedBox(height: 20),

                    Text(
                      "COMING SOON",
                      style: AppTextStyles.title.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "This feature will be available in UAS",
                      style: AppTextStyles.eighteen.copyWith(
                        color: AppColors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
