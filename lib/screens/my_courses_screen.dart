import 'package:flutter/material.dart';
import 'package:maquettereproduire/screens/course_detail_screen.dart';

// Assurez-vous que cette classe existe dans votre projet
// import 'course_detail_screen.dart';

class MyCoursesScreen extends StatefulWidget {
  const MyCoursesScreen({super.key});

  @override
  State<MyCoursesScreen> createState() => _MyCoursesScreenState();
}

class _MyCoursesScreenState extends State<MyCoursesScreen> {
  final List<EnrolledCourse> _courses = [
    EnrolledCourse(
      title: 'Cordon bleu n\'est plus un secret',
      progress: 70,
      totalModules: 45,
      completedModules: 32,
      currentModule: 'Module 8: Pourquoi l\'hygiène est cruciale en cuisine ?',
      imageUrl: 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136',
    ),
    EnrolledCourse(
      title: 'Comment devenir chef cuisinier ?',
      progress: 40,
      totalModules: 25,
      completedModules: 10,
      currentModule: 'Module 3: Comment mesurer la quantité des épices ?',
      imageUrl: 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136',
    ),
    EnrolledCourse(
      title: 'Pâtisserie française avancée',
      progress: 20,
      totalModules: 30,
      completedModules: 6,
      currentModule: 'Module 2: Les bases de la pâte à choux',
      imageUrl: 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        leading: IconButton(
        icon: const Icon(
            Icons.grid_view_rounded, // Icône 4 carrés
            color: Color(0xFF0059AB),
            size: 24,
          ),          
          color: Theme.of(context).primaryColor,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Mes Formations',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            color: Theme.of(context).primaryColor,
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _courses.length,
        itemBuilder: (context, index) {
          return _buildCourseCard(_courses[index]);
        },
      ),
    );
  }

  Widget _buildCourseCard(EnrolledCourse course) {
    return GestureDetector(
      onTap: () {
        // Navigation vers la page de détail du cours sans matrial app
        Navigator.pushNamed(context, '/course-detail', arguments: course);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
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
            // Image
            Container(
              width: 100,
              height: 120,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
                image: DecorationImage(
                  image: NetworkImage(
                    '${course.imageUrl}?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Contenu
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Titre
                    Text(
                      course.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 8),

                    // Progression
                    Text(
                      '${course.completedModules}/${course.totalModules} Modules - ${course.progress}%',
                      style: TextStyle(
                        fontSize: 14,
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Barre de progression
                    LinearProgressIndicator(
                      value: course.progress / 100,
                      backgroundColor: Colors.grey[200],
                      color: Theme.of(context).primaryColor,
                      minHeight: 6,
                      borderRadius: BorderRadius.circular(3),
                    ),

                    const SizedBox(height: 8),

                    // Module actuel
                    Text(
                      course.currentModule,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EnrolledCourse {
  final String title;
  final int progress;
  final int totalModules;
  final int completedModules;
  final String currentModule;
  final String imageUrl;

  const EnrolledCourse({
    required this.title,
    required this.progress,
    required this.totalModules,
    required this.completedModules,
    required this.currentModule,
    required this.imageUrl,
  });
}
