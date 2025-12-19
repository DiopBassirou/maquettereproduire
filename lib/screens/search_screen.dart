import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _recentSearches = [
    'Cuisine japonaise',
    'Pâtisserie facile',
    'Nutrition santé',
    'Cordon bleu',
    'Cuisine végétarienne',
    'Hygiène en cuisine',
  ];
  
  final List<String> _popularCourses = [
    'Comment devenir chef cuisinier',
    'Cordon bleu avancé',
    'Cuisine moléculaire',
    'Gestion de restaurant',
    'Diététique et nutrition',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          color: Theme.of(context).primaryColor,
          onPressed: () => Navigator.pop(context),
        ),
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(20),
          ),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Rechercher un cours...',
              border: InputBorder.none,
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              suffixIcon: IconButton(
                icon: const Icon(Icons.close, size: 20),
                onPressed: () {
                  _searchController.clear();
                },
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Rechercher',
              style: TextStyle(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Recherches récentes
          if (_recentSearches.isNotEmpty) ...[
            const Text(
              'Recherches récentes',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Column(
              children: _recentSearches.map((search) => 
                _buildSearchItem(search, isRecent: true)
              ).toList(),
            ),
            const SizedBox(height: 24),
          ],
          
          // Cours populaires
          const Text(
            'Cours populaires',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Column(
            children: _popularCourses.map((course) => 
              _buildSearchItem(course, isRecent: false)
            ).toList(),
          ),
          
          // Catégories
          const SizedBox(height: 24),
          const Text(
            'Catégories',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildCategoryChip('Cuisinier'),
              _buildCategoryChip('Cordon bleu'),
              _buildCategoryChip('Responsable'),
              _buildCategoryChip('Dégustateur'),
              _buildCategoryChip('Plongeur'),
              _buildCategoryChip('Formateur'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchItem(String text, {required bool isRecent}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(
          isRecent ? Icons.history : Icons.trending_up,
          color: Theme.of(context).primaryColor,
        ),
        title: Text(text),
        trailing: Icon(
          isRecent ? Icons.north_east : Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: () {},
      ),
    );
  }

  Widget _buildCategoryChip(String category) {
    return Chip(
      label: Text(category),
      backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
      labelStyle: TextStyle(
        color: Theme.of(context).primaryColor,
      ),
    );
  }
}