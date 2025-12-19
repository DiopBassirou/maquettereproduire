import 'package:flutter/material.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  final List<FAQItem> _faqs = [
    FAQItem(
      question: 'Comment accéder à mes formations achetées ?',
      answer: 'Vos formations sont disponibles dans la section "Mes Formations" de l\'application.',
    ),
    FAQItem(
      question: 'Puis-je télécharger les vidéos pour les regarder hors ligne ?',
      answer: 'Oui, vous pouvez télécharger les vidéos en cliquant sur l\'icône de téléchargement à côté de chaque vidéo.',
    ),
    FAQItem(
      question: 'Comment contacter un formateur ?',
      answer: 'Vous pouvez envoyer un message au formateur depuis la page de détail du cours.',
    ),
    FAQItem(
      question: 'Quelle est la durée d\'accès à une formation ?',
      answer: 'L\'accès à la formation est illimité une fois acheté.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Aide & Support'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // FAQ
          const Text(
            'Questions fréquentes',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ..._faqs.map((faq) => _buildFAQCard(faq)).toList(),
          
          const SizedBox(height: 40),
          
          // Contact support
          const Text(
            'Contactez-nous',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildContactOption(
                    icon: Icons.email,
                    title: 'Envoyer un email',
                    subtitle: 'Réponse sous 24h',
                  ),
                  const Divider(),
                  _buildContactOption(
                    icon: Icons.phone,
                    title: 'Appeler le support',
                    subtitle: 'Lun-Ven 9h-18h',
                  ),
                  const Divider(),
                  _buildContactOption(
                    icon: Icons.chat_bubble_outline,
                    title: 'Chat en direct',
                    subtitle: 'Disponible maintenant',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFAQCard(FAQItem faq) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        title: Text(
          faq.question,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
            child: Text(
              faq.answer,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactOption({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: Theme.of(context).primaryColor,
        size: 28,
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }
}

class FAQItem {
  final String question;
  final String answer;
  
  const FAQItem({required this.question, required this.answer});
}