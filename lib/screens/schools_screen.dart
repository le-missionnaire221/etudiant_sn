import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../models/school.dart';
import '../data/local/school_data.dart';
import 'school_detail_screen.dart';

class SchoolsScreen extends StatefulWidget {
  const SchoolsScreen({super.key});

  @override
  State<SchoolsScreen> createState() => _SchoolsScreenState();
}

class _SchoolsScreenState extends State<SchoolsScreen> {
  bool isEcolesSelected = true;
  String selectedFiliere = 'Toutes les filières';
  String searchQuery = '';

  List<School> get filteredSchools {
    return SchoolData.schools.where((school) {
      final bool matchesFiliere = selectedFiliere == 'Toutes les filières' ||
          school.programs.any((p) => p.name == selectedFiliere);
      final bool matchesSearch = searchQuery.isEmpty ||
          school.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          school.address.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesFiliere && matchesSearch;
    }).toList();
  }

  Map<String, int> _getFiliereCounts() {
    Map<String, int> counts = {
      'Toutes les filières': SchoolData.schools.length
    };
    for (var school in SchoolData.schools) {
      for (var program in school.programs) {
        counts[program.name] = (counts[program.name] ?? 0) + 1;
      }
    }
    return counts;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(),
              const SizedBox(height: 32),

              // Tabs
              _buildTabs(),
              const SizedBox(height: 24),

              // Content based on selected tab
              if (isEcolesSelected) ...[
                _buildSearchCard(),
                const SizedBox(height: 32),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      LucideIcons.building2,
                      size: 24,
                      color: Color(0xFF031023),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Établissements\nd\'Enseignement',
                        style: GoogleFonts.outfit(
                          fontSize: 18, // Reduced from 22
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF031023),
                          height: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Dynamic List of Schools
                if (filteredSchools.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Text(
                        'Aucune école disponible pour cette filière.',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFF6C757D),
                        ),
                      ),
                    ),
                  )
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filteredSchools.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 20),
                    itemBuilder: (context, index) {
                      final school = filteredSchools[index];
                      return _buildSchoolCard(school);
                    },
                  ),
              ] else ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Icon(
                      LucideIcons.users,
                      size: 24,
                      color: Color(0xFF031023),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Centres de Formations',
                      style: GoogleFonts.outfit(
                        fontSize: 18, // Reduced from 22
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF031023),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _buildTrainingCenterCard(
                  title: 'Institut Français Léopold Sédar Senghor',
                  subtitle: 'Enseignement des langues et culture française',
                  location: 'Dakar, Plateau',
                  category: 'Langues',
                  imageUrl:
                      'https://images.unsplash.com/photo-1517048676732-d65bc937f952?q=80&w=800',
                  programs: [
                    {
                      'name': 'Français',
                      'desc': 'Débutant à Avancé • 3-12 mois',
                      'price': '50 000 - 150 000 FCFA',
                    },
                    {
                      'name': 'Anglais',
                      'desc': 'Débutant à Avancé • 3-12 mois',
                      'price': '50 000 - 150 000 FCFA',
                    },
                    {
                      'name': 'Espagnol',
                      'desc': 'Débutant à Intermédiaire • 3-6 mois',
                      'price': '50 000 - 100 000 FCFA',
                    },
                  ],
                  phone: '+221 77 111 22 33',
                  email: 'contact@if-senegal.com',
                ),
                const SizedBox(height: 20),
                _buildTrainingCenterCard(
                  title: 'ALC (American Language Center)',
                  subtitle: 'Centre d\'enseignement de l\'anglais',
                  location: 'Dakar, Fann',
                  category: 'Langues',
                  imageUrl:
                      'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?q=80&w=800',
                  programs: [
                    {
                      'name': 'Anglais Général',
                      'desc': 'Tous niveaux • 3-12 mois',
                      'price': '60 000 - 180 000 FCFA',
                    },
                    {
                      'name': 'TOEFL Preparation',
                      'desc': 'Intermédiaire • 2 mois',
                      'price': '120 000 FCFA',
                    },
                    {
                      'name': 'Business English',
                      'desc': 'Avancé • 3 mois',
                      'price': '150 000 FCFA',
                    },
                  ],
                  phone: '+221 77 222 33 44',
                  email: 'info@alc-dakar.com',
                ),
                const SizedBox(height: 20),
                _buildTrainingCenterCard(
                  title: 'Toastmasters Dakar',
                  subtitle:
                      'Développement des compétences en prise de parole publique et leadership',
                  location: 'Dakar, Plateau',
                  category: 'Art Oratoire & Leadership',
                  imageUrl:
                      'https://images.unsplash.com/photo-1475721027464-57275c7fdb9e?q=80&w=800',
                  programs: [
                    {
                      'name': 'Prise de Parole en Public',
                      'desc': 'Débutant • 3 mois',
                      'price': '30 000 FCFA/mois',
                    },
                    {
                      'name': 'Leadership et Communication',
                      'desc': 'Intermédiaire • 6 mois',
                      'price': '30 000 FCFA/mois',
                    },
                    {
                      'name': 'Débat et Argumentation',
                      'desc': 'Avancé • 3 mois',
                      'price': '35 000 FCFA/mois',
                    },
                  ],
                  phone: '+221 77 444 55 66',
                  email: 'dakar@toastmasters.sn',
                ),
                const SizedBox(height: 20),
                _buildTrainingCenterCard(
                  title: 'Piscine Olympique',
                  subtitle: 'Cours de natation pour tous les niveaux',
                  location: 'Dakar, Amitié',
                  category: 'Natation',
                  imageUrl:
                      'https://images.unsplash.com/photo-1576610616656-d3aa5d1f4534?q=80&w=800',
                  programs: [
                    {
                      'name': 'Natation Débutant',
                      'desc': 'Enfants et Adultes • 2 mois',
                      'price': '40 000 FCFA',
                    },
                    {
                      'name': 'Perfectionnement',
                      'desc': 'Intermédiaire • 3 mois',
                      'price': '60 000 FCFA',
                    },
                    {
                      'name': 'Compétition',
                      'desc': 'Avancé • 6 mois',
                      'price': '100 000 FCFA',
                    },
                  ],
                  phone: '+221 77 666 77 88',
                  email: 'olympique@piscine-dakar.sn',
                ),
                const SizedBox(height: 20),
                _buildTrainingCenterCard(
                  title: 'Centre Équestre de Dakar',
                  subtitle: 'École d\'équitation pour tous les âges',
                  location: 'Rufisque',
                  category: 'Équitation',
                  imageUrl:
                      'https://images.unsplash.com/photo-1534447677768-be436bb09401?q=80&w=800',
                  programs: [
                    {
                      'name': 'Équitation Débutant',
                      'desc': 'Enfants et Adultes • 3 mois',
                      'price': '80 000 FCFA',
                    },
                    {
                      'name': 'Dressage',
                      'desc': 'Intermédiaire • 6 mois',
                      'price': '150 000 FCFA',
                    },
                    {
                      'name': 'Saut d\'obstacles',
                      'desc': 'Avancé • 6 mois',
                      'price': '180 000 FCFA',
                    },
                  ],
                  phone: '+221 77 888 99 00',
                  email: 'equestre@centre-dakar.sn',
                ),
              ],
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'EtudiantSN',
              style: GoogleFonts.outfit(
                fontSize: 20, // Reduced from 24
                fontWeight: FontWeight.bold,
                color: const Color(0xFF031023),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Votre guide estudiantin au Sénégal',
              style: GoogleFonts.outfit(
                fontSize: 12, // Reduced from 14
                color: const Color(0xFF6C757D),
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        PopupMenuButton<String>(
          offset: const Offset(0, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          color: Colors.white,
          elevation: 4,
          onSelected: (String language) {
            // Handle language change
          },
          itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
            PopupMenuItem<String>(
              value: 'fr',
              height: 32,
              padding: EdgeInsets.zero,
              child: Container(
                width: 110,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.symmetric(
                  vertical: 4,
                  horizontal: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDF2FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Français',
                  style: GoogleFonts.outfit(
                    fontSize: 12, // Reduced from 13
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF031023),
                  ),
                ),
              ),
            ),
            PopupMenuItem<String>(
              value: 'ar',
              height: 32,
              padding: EdgeInsets.zero,
              child: Container(
                width: 110,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Text(
                  'العربية',
                  style: GoogleFonts.outfit(
                    fontSize: 12, // Reduced from 13
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF031023),
                  ),
                ),
              ),
            ),
            PopupMenuItem<String>(
              value: 'en',
              height: 32,
              padding: EdgeInsets.zero,
              child: Container(
                width: 110,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Text(
                  'English',
                  style: GoogleFonts.outfit(
                    fontSize: 12, // Reduced from 13
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF031023),
                  ),
                ),
              ),
            ),
          ],
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE9ECEF)),
            ),
            child: const Icon(
              LucideIcons.globe,
              size: 20, // Reduced from 24
              color: Color(0xFF031023),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabs() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => isEcolesSelected = true),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    vertical: 10), // Reduced vertical padding
                decoration: BoxDecoration(
                  color: isEcolesSelected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isEcolesSelected
                      ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        LucideIcons.graduationCap,
                        size: 16, // Reduced from 18
                        color: isEcolesSelected
                            ? const Color(0xFF031023)
                            : const Color(0xFF6C757D),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Écoles/Universités',
                        style: GoogleFonts.outfit(
                          fontSize: 12, // Reduced from 13
                          fontWeight: FontWeight.w600,
                          color: isEcolesSelected
                              ? const Color(0xFF031023)
                              : const Color(0xFF6C757D),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => isEcolesSelected = false),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    vertical: 10), // Reduced vertical padding
                decoration: BoxDecoration(
                  color: !isEcolesSelected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: !isEcolesSelected
                      ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        LucideIcons.users,
                        size: 16, // Reduced from 18
                        color: !isEcolesSelected
                            ? const Color(0xFF031023)
                            : const Color(0xFF6C757D),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Centres de Formations',
                        style: GoogleFonts.outfit(
                          fontSize: 12, // Reduced from 13
                          fontWeight: FontWeight.w600,
                          color: !isEcolesSelected
                              ? const Color(0xFF031023)
                              : const Color(0xFF6C757D),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16), // Reduced padding
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE9ECEF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Rechercher un établissement',
            style: GoogleFonts.outfit(
              fontSize: 14, // Reduced from 16
              fontWeight: FontWeight.bold,
              color: const Color(0xFF031023),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Trouvez votre école par nom,\nlocalisation ou filière',
            style: GoogleFonts.outfit(
              fontSize: 12, // Reduced from 14
              color: const Color(0xFF6C757D),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          // Search Input
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F3F5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(
                  LucideIcons.search,
                  size: 16, // Reduced from 18
                  color: Color(0xFFADB5BD),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Rechercher par nom, localisation.',
                      hintStyle: GoogleFonts.outfit(
                        color: const Color(0xFFADB5BD),
                        fontSize: 12, // Reduced from 14
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 12), // Reduced padding
                    ),
                    style: GoogleFonts.outfit(
                        fontSize: 12), // Harmonized input text size
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Filter Dropdown
          LayoutBuilder(
            builder: (context, constraints) {
              return PopupMenuButton<String>(
                padding: EdgeInsets.zero,
                position: PopupMenuPosition.under,
                offset: const Offset(0,
                    8), // Décale la liste vers le bas pour ne pas couvrir le bouton
                elevation:
                    8, // Ajoute une ombre pour mieux détacher la liste du fond
                shadowColor: Colors.black.withOpacity(0.2),
                constraints: BoxConstraints(
                  minWidth: constraints.maxWidth,
                  maxWidth: constraints.maxWidth,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                onSelected: (String value) {
                  setState(() {
                    selectedFiliere = value;
                  });
                },
                itemBuilder: (BuildContext context) {
                  final counts = _getFiliereCounts();
                  final sortedKeys = counts.keys.toList()
                    ..sort((a, b) {
                      if (a == 'Toutes les filières') return -1;
                      if (b == 'Toutes les filières') return 1;
                      return a.compareTo(b);
                    });

                  return sortedKeys.map((String key) {
                    final bool isSelected = key == selectedFiliere;
                    return PopupMenuItem<String>(
                      value: key,
                      padding: EdgeInsets
                          .zero, // Permet au Container de prendre toute la place
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        color: isSelected
                            ? const Color(0xFFEDF2FF)
                            : Colors.transparent,
                        child: Text(
                          '$key (${counts[key]})',
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            fontWeight:
                                isSelected ? FontWeight.w600 : FontWeight.w400,
                            color: const Color(0xFF031023),
                          ),
                        ),
                      ),
                    );
                  }).toList();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F3F5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '$selectedFiliere (${_getFiliereCounts()[selectedFiliere]})',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFF031023),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Icon(
                        LucideIcons.chevronDown,
                        size: 16,
                        color: Color(0xFFADB5BD),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSchoolCard(School school) {
    List<String> tags = [
      '${school.programs.length} Programmes',
      '${school.contacts.length} Contacts'
    ];
    return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SchoolDetailScreen(
                school: school,
              ),
            ),
          );
        },
        child: Container(
          height: 180, // Reduced height
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20), // Slightly reduced radius
            image: DecorationImage(
              image: NetworkImage(school.imageUrl),
              fit: BoxFit.cover,
              onError: (
                exception,
                stackTrace,
              ) {}, // Fallback handled by gradient/color if fails
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
              ),
            ),
            padding: const EdgeInsets.all(16), // Reduced padding
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  school.name,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 16, // Reduced from 18
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  school.subtitle,
                  style: GoogleFonts.outfit(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 11, // Reduced from 13
                  ),
                ),
                const SizedBox(height: 8), // Reduced gap
                Row(
                  children: [
                    const Icon(LucideIcons.mapPin,
                        color: Colors.white, size: 12), // Reduced icon size
                    const SizedBox(width: 4),
                    Text(
                      school.address,
                      style: GoogleFonts.outfit(
                          color: Colors.white, fontSize: 11), // Reduced from 12
                    ),
                  ],
                ),
                const SizedBox(height: 8), // Reduced gap
                Row(
                  children: tags
                      .map(
                        (tag) => Container(
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10, // Reduced padding
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius:
                                BorderRadius.circular(6), // Reduced radius
                            border: Border.all(
                              color: Colors.white.withOpacity(0.4),
                            ),
                          ),
                          child: Text(
                            tag,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 10, // Reduced from 11
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ));
  }

  Widget _buildTrainingCenterCard({
    required String title,
    required String subtitle,
    required String location,
    required String category,
    required String imageUrl,
    required List<Map<String, String>> programs,
    required String phone,
    required String email,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20), // Reduced radius
        border: Border.all(color: const Color(0xFFE9ECEF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Image with Category Badge
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                child: Image.network(
                  imageUrl,
                  height: 150, // Reduced height
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 150,
                      color: Colors.grey[200],
                      child: const Center(
                        child: Icon(
                          LucideIcons.imageOff,
                          color: Colors.grey,
                          size: 28, // Reduced icon size
                        ),
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                top: 12, // Adjusted position
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10, // Reduced padding
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    category,
                    style: GoogleFonts.outfit(
                      fontSize: 10, // Reduced from 12
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF031023),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16), // Reduced padding
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 16, // Reduced from 18
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF031023),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.outfit(
                    fontSize: 12, // Reduced from 14
                    color: const Color(0xFF6C757D),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      LucideIcons.mapPin,
                      color: Color(0xFFADB5BD),
                      size: 14, // Reduced size
                    ),
                    const SizedBox(width: 6),
                    Text(
                      location,
                      style: GoogleFonts.outfit(
                        fontSize: 12, // Reduced from 13
                        color: const Color(0xFF495057),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'Programmes:',
                  style: GoogleFonts.outfit(
                    fontSize: 12, // Harmonized
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF031023),
                  ),
                ),
                const SizedBox(height: 12),
                ...programs.map((prog) => _buildProgramItem(prog)),
                const SizedBox(height: 12),
                const Divider(color: Color(0xFFE9ECEF), height: 1),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(
                      LucideIcons.phone,
                      color: Color(0xFF495057),
                      size: 16, // Reduced size
                    ),
                    const SizedBox(width: 8),
                    Text(
                      phone,
                      style: GoogleFonts.outfit(
                        fontSize: 12, // Reduced from 14
                        color: const Color(0xFF495057),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      LucideIcons.mail,
                      color: Color(0xFF495057),
                      size: 16, // Reduced size
                    ),
                    const SizedBox(width: 8),
                    Text(
                      email,
                      style: GoogleFonts.outfit(
                        fontSize: 12, // Reduced from 14
                        color: const Color(0xFF495057),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12), // Reduced padding
                      side: const BorderSide(color: Color(0xFFE9ECEF)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'En savoir plus',
                      style: GoogleFonts.outfit(
                        fontSize: 12, // Reduced from 14
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF031023),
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

  Widget _buildProgramItem(Map<String, String> prog) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8), // Reduced margin
      padding: const EdgeInsets.all(12), // Reduced padding
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            prog['name']!,
            style: GoogleFonts.outfit(
              fontSize: 12, // Harmonized
              fontWeight: FontWeight.w600,
              color: const Color(0xFF031023),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            prog['desc']!,
            style: GoogleFonts.outfit(
              fontSize: 11, // Reduced from 12
              color: const Color(0xFF6C757D),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            prog['price']!,
            style: GoogleFonts.outfit(
              fontSize: 12, // Reduced from 13
              fontWeight: FontWeight.w600,
              color: const Color(0xFF228BE6),
            ),
          ),
        ],
      ),
    );
  }
}
