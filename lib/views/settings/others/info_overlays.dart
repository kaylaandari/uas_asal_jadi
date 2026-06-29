import 'package:flutter/material.dart';
import 'package:project_uts/utils/app_text_styles.dart';
import 'package:project_uts/utils/app_colors.dart';

class InfoOverlay extends StatelessWidget {
  final String title;
  final Widget content;

  const InfoOverlay({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          height: MediaQuery.of(context).size.height * 0.75,
          decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 8),

              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              const SizedBox(height: 16),

              Text(title, style: AppTextStyles.title.copyWith()),

              const SizedBox(height: 16),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: content,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
