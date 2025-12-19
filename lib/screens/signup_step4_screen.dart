import 'package:flutter/material.dart';
import 'package:maquettereproduire/screens/dashboard_screen.dart';
import 'package:maquettereproduire/screens/signup_step3_screen.dart';
import 'package:maquettereproduire/theme/app_theme.dart';

class SignupStep4Screen extends StatefulWidget {
  final String profileType;
  final Map<String, String> userData;
  final List<Document> documents;
  
  const SignupStep4Screen({
    super.key,
    required this.profileType,
    required this.userData,
    required this.documents,
  });

  @override
  State<SignupStep4Screen> createState() => _SignupStep4ScreenState();
}

class _SignupStep4ScreenState extends State<SignupStep4Screen> {
  final List<Experience> _experiences = [];
  final _formKey = GlobalKey<FormState>();
  
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _companyController = TextEditingController();
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // En-tête avec bouton retour
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.arrow_back),
                      color: AppTheme.primaryColor,
                    ),
                    const Spacer(),
                    const Text(
                      'Étape 4/4',
                      style: TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 32),
                
                // Titre
                const Text(
                  'Votre expérience professionnelle',
                  style: TextStyle(
                    fontFamily: 'PlayfairDisplay',
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryColor,
                  ),
                ),
                
                const SizedBox(height: 8),
                
                Text(
                  widget.profileType == 'student'
                      ? 'Ajoutez vos stages et expériences'
                      : 'Décrivez votre parcours professionnel',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // Liste des expériences existantes
                if (_experiences.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Expériences ajoutées:',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ..._experiences.map((experience) => 
                        _buildExperienceCard(experience)
                      ).toList(),
                      const SizedBox(height: 24),
                    ],
                  ),
                
                // Formulaire d'ajout
                _buildExperienceForm(),
                
                const Spacer(),
                
                // Bouton final
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: Finaliser l'inscription
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DashboardScreen(),
                        ),
                        (route) => false,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      foregroundColor: AppTheme.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                    child: const Text(
                      'TERMINER L\'INSCRIPTION',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExperienceCard(Experience experience) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.lightGrey),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  experience.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  experience.company,
                  style: const TextStyle(
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${experience.startDate} - ${experience.endDate}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.grey,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _removeExperience(experience),
            icon: const Icon(
              Icons.close,
              color: AppTheme.red,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ajoutez une expérience',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Titre du poste
        TextFormField(
          controller: _titleController,
          decoration: InputDecoration(
            labelText: 'Titre du poste',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: AppTheme.grey,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: AppTheme.primaryColor,
                width: 2,
              ),
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Entreprise
        TextFormField(
          controller: _companyController,
          decoration: InputDecoration(
            labelText: 'Entreprise / Établissement',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: AppTheme.grey,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: AppTheme.primaryColor,
                width: 2,
              ),
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Dates début et fin
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _startDateController,
                decoration: InputDecoration(
                  labelText: 'Date Début',
                  suffixIcon: const Icon(Icons.calendar_today),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: AppTheme.grey,
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: AppTheme.primaryColor,
                      width: 2,
                    ),
                  ),
                ),
                readOnly: true,
                onTap: () => _selectDate(_startDateController, true),
              ),
            ),
            
            const SizedBox(width: 16),
            
            Expanded(
              child: TextFormField(
                controller: _endDateController,
                decoration: InputDecoration(
                  labelText: 'Date Fin',
                  suffixIcon: const Icon(Icons.calendar_today),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: AppTheme.grey,
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: AppTheme.primaryColor,
                      width: 2,
                    ),
                  ),
                ),
                readOnly: true,
                onTap: () => _selectDate(_endDateController, false),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 16),
        
        // Description
        TextFormField(
          controller: _descriptionController,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: 'Description',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: AppTheme.grey,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: AppTheme.primaryColor,
                width: 2,
              ),
            ),
          ),
        ),
        
        const SizedBox(height: 20),
        
        // Bouton ajouter
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppTheme.lightGrey,
            borderRadius: BorderRadius.circular(10),
          ),
          child: TextButton.icon(
            onPressed: _addExperience,
            icon: const Icon(Icons.add, color: AppTheme.primaryColor),
            label: const Text(
              'Ajoutez une expérience',
              style: TextStyle(color: AppTheme.primaryColor),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _selectDate(TextEditingController controller, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    
    if (picked != null) {
      controller.text = "${picked.day}/${picked.month}/${picked.year}";
    }
  }

  void _addExperience() {
    if (_titleController.text.isNotEmpty && 
        _companyController.text.isNotEmpty) {
      setState(() {
        _experiences.add(Experience(
          title: _titleController.text,
          company: _companyController.text,
          startDate: _startDateController.text,
          endDate: _endDateController.text,
          description: _descriptionController.text,
        ));
        
        // Réinitialiser les champs
        _titleController.clear();
        _companyController.clear();
        _startDateController.clear();
        _endDateController.clear();
        _descriptionController.clear();
      });
    }
  }

  void _removeExperience(Experience experience) {
    setState(() {
      _experiences.remove(experience);
    });
  }
}

class Experience {
  final String title;
  final String company;
  final String startDate;
  final String endDate;
  final String description;
  
  Experience({
    required this.title,
    required this.company,
    required this.startDate,
    required this.endDate,
    required this.description,
  });
}