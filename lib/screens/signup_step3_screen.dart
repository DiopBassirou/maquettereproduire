import 'package:flutter/material.dart';
import 'package:maquettereproduire/screens/signup_step4_screen.dart';
import 'package:maquettereproduire/theme/app_theme.dart';

class SignupStep3Screen extends StatefulWidget {
  final String profileType;
  final Map<String, String> userData;
  
  const SignupStep3Screen({
    super.key,
    required this.profileType,
    required this.userData,
  });

  @override
  State<SignupStep3Screen> createState() => _SignupStep3ScreenState();
}

class _SignupStep3ScreenState extends State<SignupStep3Screen> {
  final List<Document> _uploadedDocuments = [];
  List<Document> get _requiredDocuments => [
    Document(name: 'CV', required: true),
    Document(name: 'Lettre de motivation', required: true),
    Document(name: 'Diplômes', required: widget.profileType == 'student'),
    Document(name: 'RIB', required: true),
    Document(name: 'Attestation de sécurité', required: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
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
                    'Étape 3/4',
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
                'Vos documents',
                style: TextStyle(
                  fontFamily: 'PlayfairDisplay',
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                ),
              ),
              
              const SizedBox(height: 8),
              
              const Text(
                'Téléchargez les documents requis pour compléter votre inscription',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),
              
              const SizedBox(height: 40),
              
              // Liste des documents
              Expanded(
                child: ListView.builder(
                  itemCount: _requiredDocuments.length,
                  itemBuilder: (context, index) {
                    final document = _requiredDocuments[index];
                    final uploadedDoc = _uploadedDocuments
                        .where((d) => d.name == document.name)
                        .firstOrNull;
                    
                    return _buildDocumentRow(document, uploadedDoc);
                  },
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Bouton continuer
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _uploadedDocuments.length >= 
                      _requiredDocuments.where((d) => d.required).length
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignupStep4Screen(
                                profileType: widget.profileType,
                                userData: widget.userData,
                                documents: _uploadedDocuments,
                              ),
                            ),
                          );
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: AppTheme.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                  ),
                  child: const Text(
                    'CONTINUER',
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
    );
  }

  Widget _buildDocumentRow(Document requiredDoc, Document? uploadedDoc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.lightGrey),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Icône document
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.description,
              color: AppTheme.primaryColor,
            ),
          ),
          
          const SizedBox(width: 16),
          
          // Nom du document
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  requiredDoc.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
                if (requiredDoc.required)
                  const Text(
                    'Obligatoire',
                    style: TextStyle(
                      color: AppTheme.red,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),
          
          // Badge si uploadé ou bouton upload
          if (uploadedDoc != null)
            _buildDocumentBadge(uploadedDoc)
          else
            IconButton(
              onPressed: () => _uploadDocument(requiredDoc),
              icon: const Icon(Icons.upload, color: AppTheme.primaryColor),
            ),
        ],
      ),
    );
  }

  Widget _buildDocumentBadge(Document document) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.lightGrey,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${document.name.split('.').first}.pdf',
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => _removeDocument(document),
            child: Container(
              width: 20,
              height: 20,
              decoration: const BoxDecoration(
                color: AppTheme.red,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.close,
                size: 14,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _uploadDocument(Document document) {
    // Simuler l'upload
    setState(() {
      _uploadedDocuments.add(Document(
        name: document.name,
        required: document.required,
        fileName: '${document.name.toLowerCase()}_${DateTime.now().millisecondsSinceEpoch}.pdf',
      ));
    });
  }

  void _removeDocument(Document document) {
    setState(() {
      _uploadedDocuments.removeWhere((d) => d.name == document.name);
    });
  }
}

class Document {
  final String name;
  final bool required;
  final String? fileName;
  
  Document({
    required this.name,
    required this.required,
    this.fileName,
  });
}