import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Course> _popularCourses = [
    Course(
      id: '1',
      title: 'Comment devenir chef cuisinier ?',
      rating: 4.6,
      instructor: 'Patrick Favre',
      imageUrl: 'assets/images/course1.jpg',
      tag: 'Tout savoir',
    ),
    Course(
      id: '2',
      title: 'Cordon bleu n\'est plus un secret',
      rating: 4.0,
      instructor: 'Patrick Payne',
      imageUrl: 'assets/images/course2.jpg',
      tag: 'Tout savoir',
    ),
    Course(
      id: '3',
      title: 'Hygiène en cuisine professionnelle',
      rating: 4.3,
      instructor: 'Emmanuel Ho',
      imageUrl: 'assets/images/course3.jpg',
      tag: 'Nouveau',
    ),
  ];

  final List<Course> _myCourses = [
    Course(
      id: '4',
      title: 'Cordon bleu n\'est plus un secret',
      progress: 70,
      moduleCount: 45,
      currentModule: 'Module 8',
      moduleTitle: 'Pourquoi l\'hygiène est cruciale en cuisine ?',
      imageUrl: 'assets/images/my_course1.jpg',
    ),
    Course(
      id: '5',
      title: 'Comment devenir chef cuisinier ?',
      progress: 40,
      moduleCount: 25,
      currentModule: 'Module 3',
      moduleTitle: 'Comment mesurer la quantité des épices ?',
      imageUrl: 'assets/images/my_course2.jpg',
    ),
  ];

  final List<String> _categories = [
    'Cuisinier / Cuisinière',
    'Cordon bleu',
    'Responsable de restauration',
    'Dégustateur / Testeur',
    'Plongeur / Agent de propreté',
    'Formateur',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Color(0xFF0059AB),
        leading: IconButton(
          onPressed: () {
            // Menu drawer
          },
          icon: const Icon(
            Icons.grid_view_rounded, // Icône 4 carrés
            color: Color(0xFFF8F9FA),
            size: 24,
          ),
        ),
        title: Text(
          'Accueil',
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: const Color(0xFFF8F9FA),
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: badges.Badge(
              position: badges.BadgePosition.topEnd(top: -8, end: -8),
              badgeContent: const Text(
                '2',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
              badgeStyle: const badges.BadgeStyle(badgeColor: Colors.red),
              child: IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.notifications_none,
                  color: Color(0xFFF8F9FA),
                  size: 28,
                ),
              ),
            ),
          ),
        ],
        elevation: 0,
      ),
      body: WillPopScope(
        onWillPop: () async {
          if (_selectedIndex != 0) {
            setState(() {
              _selectedIndex = 0;
            });
            return false;
          }
          return true;
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bannière Hero
              _buildHeroBanner(),

              const SizedBox(height: 24),

              // Tags de filtrage
              _buildCategoryTags(),

              const SizedBox(height: 24),

              // Section: Formations les plus suivies
              _buildSection(
                title: 'Formations les plus suivies',
                seeMore: true,
                child: SizedBox(
                  height: 260,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _popularCourses.length,
                    itemBuilder: (context, index) {
                      return _buildCourseCard(_popularCourses[index]);
                    },
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Section: Découvrez ARS en vidéos
              _buildVideoSection(),

              const SizedBox(height: 32),

              // Section: Des cours pour vous
              _buildSection(
                title: 'Des cours pour vous',
                seeMore: true,
                child: SizedBox(
                  height: 260,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _popularCourses.length,
                    itemBuilder: (context, index) {
                      return _buildCourseCard(_popularCourses[index]);
                    },
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Section: Mes Formations récentes
              _buildSection(
                title: 'Mes Formations récentes',
                seeMore: true,
                child: SizedBox(
                  height: 260,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _popularCourses.length,
                    itemBuilder: (context, index) {
                      return _buildCourseCard(_popularCourses[index]);
                    },
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Section: Mes Formations (avec progression)
              _buildSection(
                title: 'Mes Formations',
                seeMore: false,
                child: Column(
                  children: _myCourses
                      .map((course) => _buildMyCourseCard(course))
                      .toList(),
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo ARS
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0059AB),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'ARS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Titre
                Text(
                  'Apprenez à cuisiner comme un pro, et commencez à gagner votre vie.',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1A1A1A),
                  ),
                ),

                const SizedBox(height: 20),

                // Bouton S'inscrire
                Container(
                  width: 120,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0059AB),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Center(
                    child: Text(
                      'S\'inscrire',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 20),

          // Image de chef
          Container(
            width: 120,
            height: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color(0xFFE3F2FD), // Couleur de placeholder
              image: const DecorationImage(
                image: NetworkImage(
                  'https://images.unsplash.com/photo-1577219491135-ce391730fb2c?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: const Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(
                  Icons.workspace_premium,
                  color: Colors.amber,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTags() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              'Dites-nous ceux qui vous intéressent ?',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1A1A1A),
              ),
            ),
          ),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _categories.map((category) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFE0E0E0), width: 1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Icône spécifique selon la catégorie
                    _getCategoryIcon(category),
                    const SizedBox(width: 8),
                    Text(
                      category,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: const Color(0xFF666666),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _getCategoryIcon(String category) {
    if (category.contains('Cuisinier')) {
      return const Icon(
        Icons.restaurant_menu,
        size: 16,
        color: Color(0xFF0059AB),
      );
    } else if (category.contains('Cordon')) {
      return const Icon(Icons.emoji_events, size: 16, color: Color(0xFF0059AB));
    } else if (category.contains('Responsable')) {
      return const Icon(
        Icons.business_center,
        size: 16,
        color: Color(0xFF0059AB),
      );
    } else if (category.contains('Dégustateur')) {
      return const Icon(Icons.restaurant, size: 16, color: Color(0xFF0059AB));
    } else if (category.contains('Plongeur')) {
      return const Icon(Icons.clean_hands, size: 16, color: Color(0xFF0059AB));
    } else if (category.contains('Formateur')) {
      return const Icon(Icons.school, size: 16, color: Color(0xFF0059AB));
    }
    return const Icon(Icons.category, size: 16, color: Color(0xFF0059AB));
  }

  Widget _buildSection({
    required String title,
    required bool seeMore,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1A1A1A),
                ),
              ),
              if (seeMore)
                GestureDetector(
                  onTap: () {},
                  child: Row(
                    children: [
                      Text(
                        'Voir plus',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: const Color(0xFF0059AB),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 12,
                        color: Color(0xFF0059AB),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        child,
      ],
    );
  }

  Widget _buildCourseCard(Course course) {
    return Container(
      width: 240,
      margin: const EdgeInsets.only(left: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image avec badge
          Stack(
            children: [
              Container(
                width: double.infinity,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  color: const Color(0xFFE3F2FD), // Couleur de placeholder
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // Badge "Tout savoir"
              if (course.tag != null)
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0059AB),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.lightbulb_outline,
                          size: 12,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          course.tag!,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),

          // Contenu
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Titre
                Text(
                  course.title,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1A1A1A),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 12),

                // Note et étoiles
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF8E1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        children: [
                          Text(
                            course.rating.toString(),
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFFF57C00),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.star,
                            size: 14,
                            color: Color(0xFFF57C00),
                          ),
                          const SizedBox(width: 4),
                          const Text(
                            '/5',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFFF57C00),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: Text(
                        course.instructor ?? '',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: const Color(0xFF666666),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Bouton Terminer ou voir
                Container(
                  width: double.infinity,
                  height: 36,
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFF0059AB)),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Text(
                      course.progress == null ? 'Voir plus' : 'Continuer',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: const Color(0xFF0059AB),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMyCourseCard(Course course) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Image avec badge de progression
          Stack(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: const Color(0xFFE3F2FD),
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // Badge de progression
              Positioned(
                bottom: -4,
                right: -4,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0059AB),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Center(
                    child: Text(
                      '${course.progress}%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 16),

          // Contenu
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Titre
                Text(
                  course.title,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1A1A1A),
                  ),
                ),

                const SizedBox(height: 4),

                // Info modules
                Row(
                  children: [
                    const Icon(
                      Icons.menu_book,
                      size: 14,
                      color: Color(0xFF666666),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${course.moduleCount} Modules',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: const Color(0xFF666666),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${course.progress}% terminé',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: const Color(0xFF0059AB),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                // Barre de progression
                const SizedBox(height: 8),
                Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0E0E0),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: course.progress! / 100,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF0059AB), Color(0xFF2196F3)],
                        ),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // Module actuel
                if (course.currentModule != null && course.moduleTitle != null)
                  Row(
                    children: [
                      const Icon(
                        Icons.play_circle_outline,
                        size: 12,
                        color: Color(0xFF999999),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${course.currentModule}: ${course.moduleTitle}',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: const Color(0xFF999999),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Découvrez ARS en vidéos',
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF1A1A1A),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'Ces vidéos vous expliquent comment faire pour réussir dans les métiers de la cuisine grâce à ARS : inscription, formation, missions, et conseils pratiques.',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: const Color(0xFF666666),
              height: 1.5,
            ),
          ),

          const SizedBox(height: 16),

          // Container vidéo
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color(0xFFE3F2FD),
              image: const DecorationImage(
                image: NetworkImage(
                  'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80',
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                // Overlay sombre
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.3),
                        Colors.black.withOpacity(0.6),
                      ],
                    ),
                  ),
                ),

                // Bouton play
                Center(
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.play_arrow,
                      size: 40,
                      color: Color(0xFF0059AB),
                    ),
                  ),
                ),

                // Badge ARS
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0059AB),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'ARS',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Accueil
              _buildBottomNavItem(
                icon: Icons.home_outlined,
                activeIcon: Icons.home_filled,
                label: 'Accueil',
                isActive: _selectedIndex == 0,
                onTap: () => setState(() => _selectedIndex = 0),
              ),

              // Cours
              _buildBottomNavItem(
                icon: Icons.menu_book_outlined,
                activeIcon: Icons.menu_book,
                label: 'Cours',
                isActive: _selectedIndex == 1,
                onTap: () => setState(() {
                  // _selectedIndex = 1;
                  Navigator.pushNamed(context, '/my-courses');
                }),
              ),

              // Recherche
              _buildBottomNavItem(
                icon: Icons.search_outlined,
                activeIcon: Icons.search,
                label: 'Recherche',
                isActive: _selectedIndex == 2,
                onTap: () => setState(() {
                  // _selectedIndex = 2;
                  Navigator.pushNamed(context, '/search');
                }),
              ),

              // Profil
              _buildBottomNavItem(
                icon: Icons.person_outline,
                activeIcon: Icons.person,
                label: 'Profil',
                isActive: _selectedIndex == 3,
                onTap: () {
                  setState(() => _selectedIndex = 3);
                  Navigator.pushNamed(context, '/login');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isActive
                  ? const Color(0xFF0059AB).withOpacity(0.1)
                  : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isActive ? activeIcon : icon,
              size: 24,
              color: isActive
                  ? const Color(0xFF0059AB)
                  : const Color(0xFF999999),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: isActive
                  ? const Color(0xFF0059AB)
                  : const Color(0xFF999999),
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

class Course {
  final String id;
  final String title;
  final double? rating;
  final String? instructor;
  final String imageUrl;
  final String? tag;
  final int? progress;
  final int? moduleCount;
  final String? currentModule;
  final String? moduleTitle;

  Course({
    required this.id,
    required this.title,
    this.rating,
    this.instructor,
    required this.imageUrl,
    this.tag,
    this.progress,
    this.moduleCount,
    this.currentModule,
    this.moduleTitle,
  });
}
