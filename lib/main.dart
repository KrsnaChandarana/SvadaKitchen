import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart' hide AuthProvider;
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'screens/favourites_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/recipe_detail_screen.dart';
import 'screens/step_screen.dart';
import 'providers/auth_provider.dart';
import 'providers/recipe_provider.dart';
import 'models/recipe_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const SvadaApp());
}

class SvadaApp extends StatelessWidget {
  const SvadaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(seedColor: const Color(0xFFFF6F00));

    final textTheme = GoogleFonts.poppinsTextTheme();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => RecipeProvider()),
      ],
      child: MaterialApp(
        title: 'Svāda',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.light,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: colorScheme,
          scaffoldBackgroundColor: colorScheme.background,
          appBarTheme: AppBarTheme(
            backgroundColor: colorScheme.primary,
            foregroundColor: Colors.white,
            elevation: 2,
          ),
          textTheme: textTheme,
          cardTheme: CardThemeData(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 3,
          ),
        ),
        routes: {
          '/login': (_) => const LoginScreen(),
          '/signup': (_) => const SignupScreen(),
          '/home': (_) => const HomeScreen(),
          '/favourites': (_) => const FavouritesScreen(),
          '/profile': (_) => const ProfileScreen(),
          '/recipe': (ctx) {
            final args = ModalRoute.of(ctx)!.settings.arguments as Recipe?;
            if (args == null) return const Scaffold(body: Center(child: Text('No recipe')));
            return RecipeDetailScreen(recipe: args);
          },
          '/steps': (ctx) {
            final args = ModalRoute.of(ctx)!.settings.arguments as Recipe?;
            if (args == null) return const Scaffold(body: Center(child: Text('No steps')));
            return StepScreen(recipe: args);
          },
        },
        home: const SplashScreen(),
      ),
    );
  }
}
