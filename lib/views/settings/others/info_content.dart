import 'package:flutter/material.dart';
import 'package:project_uts/utils/app_text_styles.dart';

Widget bulletText(String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("• ", style: TextStyle(fontSize: 18)),
        Expanded(
          child: Text(text, style: AppTextStyles.fifteen.copyWith(height: 1.6)),
        ),
      ],
    ),
  );
}

Widget privacyPolicyContent() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 20),
      Text(
        "Information We Collect",
        style: AppTextStyles.twenty.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 10),
      Text(
        "We may collect the following information:",
        style: AppTextStyles.eighteen,
      ),
      const SizedBox(height: 10),
      bulletText("Basic user information (such as username or email)."),
      bulletText(
        "Content created by users (recipes, posts, likes, and saved recipes).",
      ),
      bulletText("Usage data (such as interactions within the app)."),

      const SizedBox(height: 15),

      Text(
        "How We Use Information",
        style: AppTextStyles.eighteen.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 10),
      Text(
        "The information we collect is used to:",
        style: AppTextStyles.fifteen,
      ),
      const SizedBox(height: 10),
      bulletText("Provide and improve app features."),
      bulletText("Allow users to post, like, save, and search recipes."),
      bulletText("Enhance user experience and app performance."),

      const SizedBox(height: 15),

      Text(
        "Data Protection",
        style: AppTextStyles.eighteen.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 10),
      Text(
        "We are committed to keeping user data secure. However, as this application is a student project, security measures are implemented at a basic level and may not be fully optimized for real-world deployment",
        style: AppTextStyles.fifteen,
      ),

      const SizedBox(height: 15),

      Text(
        "Sharing of Information",
        style: AppTextStyles.eighteen.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 10),
      Text(
        "We do not sell or share user data with third parties. All data is used only within the application for its intended functionality.",
        style: AppTextStyles.fifteen,
      ),

      const SizedBox(height: 15),

      Text(
        "User Content",
        style: AppTextStyles.eighteen.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 10),
      Text(
        "Any content posted by users (such as recipes) may be visible to other users within the app..",
        style: AppTextStyles.fifteen,
      ),

      const SizedBox(height: 15),

      Text(
        "This Privacy Policy may be updated as the application develops.",
        style: AppTextStyles.eighteen.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 30),
    ],
  );
}

Widget termsContent() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 20),
      Text(
        "By using this Cook App, you agree to the following terms:",
        style: AppTextStyles.eighteen.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 15),
      Text(
        "1. Use of the Application",
        style: AppTextStyles.fifteen.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 10),
      bulletText("The app is intended for sharing and discovering recipes."),
      bulletText("Users agree to use the app responsibly and respectfully."),

      const SizedBox(height: 15),
      Text(
        "2. User Content",
        style: AppTextStyles.eighteen.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 10),
      bulletText("Users are responsible for the content they post."),
      bulletText(
        "Content must not include harmful, offensive, or inappropriate material.",
      ),
      bulletText(
        "The app has the right to remove content that violates these rules.",
      ),

      const SizedBox(height: 15),
      Text(
        "3. Account Responsibility",
        style: AppTextStyles.eighteen.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 10),
      bulletText(
        "Users are responsible for maintaining their own account information.",
      ),
      bulletText(
        "Any activity under the account is the user's responsibility.",
      ),

      const SizedBox(height: 15),
      Text(
        "4. Intellectual Property",
        style: AppTextStyles.eighteen.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 10),
      bulletText("Users retain ownership of the recipes they post."),
      bulletText(
        "By posting content, users allow the app to display and share it within the platform.",
      ),

      const SizedBox(height: 15),
      Text(
        "5. Limitation of Liability",
        style: AppTextStyles.eighteen.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 10),
      bulletText("This application is developed for educational purposes."),
      bulletText(
        "We are not responsible for any issues, losses, or damages resulting from the use of the app.",
      ),

      const SizedBox(height: 15),
      Text(
        "These Terms and Conditions may be updated at any time as the application evolves.",
        style: AppTextStyles.eighteen.copyWith(fontWeight: FontWeight.bold),
      ),
    ],
  );
}

Widget aboutContent() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Welcome to our Cooking Recipe App, a social-media style platform where users can share and discover delicious recipes.",
        style: AppTextStyles.eighteen.copyWith(height: 1.6),
        textAlign: TextAlign.justify,
      ),

      const SizedBox(height: 16),

      Text(
        "This app allows people to connect through food by posting their own recipes, exploring dishes from others, and interacting within a community of cooking enthusiasts.",
        style: AppTextStyles.eighteen.copyWith(height: 1.6),
        textAlign: TextAlign.justify,
      ),

      const SizedBox(height: 16),

      Text(
        "With features such as posting recipes, liking posts, saving favorite recipes, and searching for dishes, the app makes it easy for users to find inspiration and share their culinary creations.",
        style: AppTextStyles.eighteen.copyWith(height: 1.6),
        textAlign: TextAlign.justify,
      ),

      const SizedBox(height: 16),

      Text(
        "This application was developed by Asal Jadi as a Mobile Application Development group project to create a simple and interactive platform for sharing cooking ideas and learning more about mobile application development.",
        style: AppTextStyles.eighteen.copyWith(height: 1.6),
        textAlign: TextAlign.justify,
      ),

      const SizedBox(height: 30),
    ],
  );
}
