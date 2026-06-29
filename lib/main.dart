import 'package:flutter/material.dart';
import 'package:project_uts/views/auth/sign_landing.dart';
import 'package:project_uts/views/home/homepage_all.dart';
import 'package:provider/provider.dart';
import 'package:project_uts/providers/user_provider.dart';
import 'package:project_uts/providers/recipe_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:project_uts/providers/recipe_detail_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {}

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()..loadUserData()),
        ChangeNotifierProvider(create: (_) => RecipeProvider()),
        ChangeNotifierProvider(create: (_) => RecipeDetailProvider()),
      ],
      child: const ProjectUTS(),
    ),
  );
}

class ProjectUTS extends StatelessWidget {
  const ProjectUTS({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Project UTS Recipe App',
      theme: ThemeData(fontFamily: 'Poppins', primarySwatch: Colors.orange),
      home: FirebaseAuth.instance.currentUser == null
          ? const SignLandingPage()
          : const HomePageAll(),
    );
  }
}
