import 'package:flutter/material.dart';
import 'package:maquettereproduire/screens/onboarding_screen.dart';

// Import des nouvelles pages
import 'screens/course_detail_screen.dart';
import 'screens/my_courses_screen.dart';
import 'screens/search_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/language_screen.dart';
import 'screens/about_screen.dart';
import 'screens/help_screen.dart';
import 'screens/home_screen.dart' hide Course;
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ARS Formation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF0059AB),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Color(0xFF0059AB)),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/course-detail': (context) => CourseDetailScreen(
          course: Course(id: '1', title: 'Cours démo'),
        ),
        '/my-courses': (context) => const MyCoursesScreen(),
        '/search': (context) => const SearchScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/language': (context) => const LanguageScreen(),
        '/about': (context) => const AboutScreen(),
        '/help': (context) => const HelpScreen(),
      },
    );
  }
}