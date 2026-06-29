import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:project_uts/data/recipe_data.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserProvider extends ChangeNotifier {
  String _username = "";
  String _email = "";
  String _profileImage = "assets/images/default_profile.jpg";
  String _password = "";
  String _bioName = "";
  String _aboutMe = "";

  String get username => _username;
  String get password => _password;
  String get email => _email;
  String get profileImage => _profileImage;
  String get bioName => _bioName;
  String get aboutMe => _aboutMe;

  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final user = FirebaseAuth.instance.currentUser;

    final email = user?.email ?? "";

    _email = email;

    _username =
        prefs.getString("username_$email") ?? user?.displayName ?? "User";

    _password = prefs.getString("password_$email") ?? "";

    _profileImage =
        prefs.getString("profile_image_$email") ??
        "assets/images/default_profile.jpg";

    _bioName = prefs.getString("bio_name_$email") ?? "";

    _aboutMe = prefs.getString("about_me_$email") ?? "";

    notifyListeners();
  }

  Future<void> changeProfileImage(String imagePath) async {
    _profileImage = imagePath;

    final prefs = await SharedPreferences.getInstance();
    final email = FirebaseAuth.instance.currentUser?.email ?? "";

    await prefs.setString("profile_image_$email", imagePath);

    notifyListeners();
  }

  Future<void> changeUsername(String username) async {
    final oldUsername = _username;

    for (var recipe in RecipeData.recipes) {
      if (recipe.user == oldUsername) {
        recipe.user = username;
      }
    }

    _username = username;

    final prefs = await SharedPreferences.getInstance();
    final email = FirebaseAuth.instance.currentUser?.email ?? "";

    await prefs.setString("username_$email", username);

    await FirebaseAuth.instance.currentUser?.updateDisplayName(username);

    await FirebaseAuth.instance.currentUser?.reload();

    notifyListeners();
  }

  Future<void> changePassword(String newPassword) async {
    _password = newPassword;

    final prefs = await SharedPreferences.getInstance();
    final email = FirebaseAuth.instance.currentUser?.email ?? "";

    await prefs.setString("password_$email", newPassword);

    notifyListeners();
  }

  Future<void> changeEmail(String email) async {
    _email = email;

    notifyListeners();
  }

  Future<void> changeBioName(String value) async {
    _bioName = value;

    final prefs = await SharedPreferences.getInstance();
    final email = FirebaseAuth.instance.currentUser?.email ?? "";

    await prefs.setString("bio_name_$email", value);

    notifyListeners();
  }

  Future<void> changeAboutMe(String value) async {
    _aboutMe = value;

    final prefs = await SharedPreferences.getInstance();
    final email = FirebaseAuth.instance.currentUser?.email ?? "";

    await prefs.setString("about_me_$email", value);

    notifyListeners();
  }

  Future<void> saveLoggedAccount({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> accounts = prefs.getStringList("logged_accounts") ?? [];

    if (!accounts.contains(email)) {
      accounts.add(email);
      await prefs.setStringList("logged_accounts", accounts);
    }

    await prefs.setString("password_$email", password);
  }

  Future<List<String>> getLoggedAccounts() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList("logged_accounts") ?? [];
  }

  Future<String?> getAccountPassword(String email) async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString("password_$email");
  }

  Future<void> removeLoggedAccount(String email) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> accounts = prefs.getStringList("logged_accounts") ?? [];

    accounts.remove(email);

    await prefs.setStringList("logged_accounts", accounts);

    await prefs.remove("password_$email");
  }

  Future<String> getProfileImageByEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString("profile_image_$email") ??
        "assets/icons/profile.png";
  }
}
