import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  
  BuildContext? get context => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('À propos de ARS'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Logo et version
          Column(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Text(
                    'ARS',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'ARS - Agence de Restauration & Santé',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Version 1.0.0',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
          
          const SizedBox(height: 40),
          
          // Mission
          const Text(
            'Notre Mission',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'ARS a pour mission de démocratiser l\'accès à une formation culinaire de qualité. Nous croyons que chacun peut apprendre à cuisiner comme un professionnel et transformer sa passion en carrière.',
            style: TextStyle(fontSize: 16, height: 1.6),
          ),
          
          const SizedBox(height: 30),
          
          // Contact
          const Text(
            'Contact',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          _buildContactItem(Icons.email, 'contact@ars-formation.com'),
          _buildContactItem(Icons.phone, '+33 1 23 45 67 89'),
          _buildContactItem(Icons.location_on, '123 Rue de la Cuisine, 75001 Paris'),
          
          const SizedBox(height: 30),
          
          // Mentions légales
          const Text(
            'Mentions légales',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'SARL ARS Formation\nCapital social : 50 000 €\nRCS Paris 123 456 789\nSIRET : 123 456 789 00012',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context!).primaryColor, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}