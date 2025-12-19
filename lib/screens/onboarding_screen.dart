import 'package:flutter/material.dart';
import 'package:maquettereproduire/screens/dashboard_screen.dart';
import 'package:maquettereproduire/screens/home_screen.dart';
import 'package:maquettereproduire/screens/login_screen.dart';
import 'package:maquettereproduire/theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'Rejoignez ARS',
      subtitle: 'Découvrez une communauté de chefs passionnés',
      imageAsset: 'assets/images/chef1.jpg', // À remplacer par vos assets
    ),
    OnboardingPage(
      title: 'Formez-Vous',
      subtitle: 'Accédez à des formations exclusives',
      imageAsset: 'assets/images/chef2.png',
    ),
    OnboardingPage(
      title: 'Collaborez',
      subtitle: 'Travaillez sur des projets prestigieux',
      imageAsset: 'assets/images/chef3.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryColor,
      body: SafeArea(
        child: Stack(
          children: [
            // Icônes de cuisine en arrière-plan
            _buildBackgroundIcons(),
            
            // Contenu principal
            Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _pages.length,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                    },
                    itemBuilder: (context, index) {
                      return _buildOnboardingPage(_pages[index]);
                    },
                  ),
                ),
                
                // Indicateurs de page
                _buildPageIndicators(),
                
                // Bouton suivant
                Padding(
                  padding: const EdgeInsets.only(bottom: 40, top: 20),
                  child: _buildNextButton(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundIcons() {
    return Opacity(
      opacity: 0.1,
      child: Stack(
        children: [
          Positioned(
            top: 100,
            left: 30,
            child: Icon(Icons.restaurant_menu, size: 50, color: AppTheme.white),
          ),
          Positioned(
            top: 200,
            right: 40,
            child: Icon(Icons.emoji_food_beverage, size: 40, color: AppTheme.white),
          ),
          Positioned(
            bottom: 150,
            left: 50,
            child: Icon(Icons.kitchen, size: 60, color: AppTheme.white),
          ),
          Positioned(
            bottom: 250,
            right: 30,
            child: Icon(Icons.local_dining, size: 45, color: AppTheme.white),
          ),
        ],
      ),
    );
  }

  Widget _buildOnboardingPage(OnboardingPage page) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 2),
          
          // Titre
          Text(
            page.title,
            style: const TextStyle(
              fontFamily: 'PlayfairDisplay',
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppTheme.white,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 16),
          
          // Sous-titre
          Text(
            page.subtitle,
            style: const TextStyle(
              fontFamily: 'Roboto',
              fontSize: 16,
              color: AppTheme.white,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          
          const Spacer(),
          
          // Image du chef
          Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                page.imageAsset,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.person, size: 100, color: Colors.grey),
                  );
                },
              ),
            ),
          ),
          
          const Spacer(flex: 2),
        ],
      ),
    );
  }

  Widget _buildPageIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_pages.length, (index) {
        return Container(
          width: 8,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _currentPage == index 
                ? AppTheme.white 
                : AppTheme.white.withOpacity(0.5),
          ),
        );
      }),
    );
  }

  Widget _buildNextButton() {
    return Container(
      width: 60,
      height: 60,
      decoration: const BoxDecoration(
        color: AppTheme.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: IconButton(
        onPressed: () {
          if (_currentPage < _pages.length - 1) {
            _pageController.nextPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          } else {
            // Navigation vers l'écran principal
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          }
        },
        icon: Icon(
          Icons.arrow_forward_ios,
          color: AppTheme.primaryColor,
          size: 24,
        ),
      ),
    );
  }
}

class OnboardingPage {
  final String title;
  final String subtitle;
  final String imageAsset;

  OnboardingPage({
    required this.title,
    required this.subtitle,
    required this.imageAsset,
  });
}