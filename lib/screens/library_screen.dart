import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  String selectedTab = 'Par Filière';
  String searchQuery = '';
  String selectedRegion = 'Toutes les régions';

  final List<PhysicalLibrary> physicalLibraries = [
    PhysicalLibrary(
      name: 'Bibliothèque Centrale UCAD',
      region: 'Dakar',
      description:
          'Grande bibliothèque universitaire avec plus de 200 000 ouvrages',
      address:
          'Bâtiment de la Bibliothèque Centrale, Avenue Cheikh Anta Diop, en face de la Faculté des Sciences',
      priceRange: '10 000 - 15 000 F',
      nearbySchools: ['UCAD', 'ESP'],
      hours: 'Lun-Sam: 8h-20h',
      phone: '+221 33 824 69 81',
      email: 'biblio@ucad.edu.sn',
      services: [
        'Salle de lecture',
        'WiFi gratuit',
        'Ordinateurs',
        'Impressions',
        'Prêt de livres (15 jours)'
      ],
    ),
    PhysicalLibrary(
      name: 'Bibliothèque Universitaire ESP',
      region: 'Dakar',
      description: 'Spécialisée en sciences et technologies',
      address: 'Campus ESP, Bâtiment C, 1er étage, Route de la Corniche Ouest',
      priceRange: '8 000 - 12 000 F',
      nearbySchools: ['ESP', 'UCAD'],
      hours: 'Lun-Ven: 8h-18h',
      phone: '+221 33 825 88 88',
      email: 'biblio@esp.sn',
      services: [
        'Salle de lecture',
        'WiFi gratuit',
        'Salles de groupe',
        'Documentation technique'
      ],
    ),
    PhysicalLibrary(
      name: 'Médiathèque de Liberté 6',
      region: 'Dakar',
      description: 'Bibliothèque moderne avec ressources numériques',
      address:
          'VDN Extension, près du rond-point Liberté 6, à côté de la pharmacie Guigon',
      priceRange: '20 000 FCFA',
      nearbySchools: ['ESTM', 'Euromed', 'ISM'],
      hours: 'Lun-Sam: 9h-19h, Dim: 10h-16h',
      phone: '+221 33 867 45 23',
      email: 'contact@medialiberte6.sn',
      services: [
        'Salle de lecture',
        'WiFi gratuit',
        'E-books',
        'Impressions',
        'Scanner',
        'Espace multimédia'
      ],
    ),
    PhysicalLibrary(
      name: 'Bibliothèque Municipale de Kaolack',
      region: 'Kaolack',
      description: 'Bibliothèque publique pour étudiants et chercheurs',
      address: 'Avenue Valdiodio Ndiaye, à côté de la Mairie de Kaolack',
      priceRange: '8 000 FCFA',
      nearbySchools: ['USDD'],
      hours: 'Lun-Ven: 8h-17h',
      phone: '+221 33 941 23 45',
      email: 'biblio.kaolack@culture.sn',
      services: [
        'Salle de lecture',
        'Prêt de livres',
        'Salle informatique',
        'Photocopies'
      ],
    ),
  ];

  final List<Novel> novels = [
    Novel(
      title: 'Une si longue lettre',
      author: 'Mariama Bâ',
      downloads: '567',
      category: 'Roman',
    ),
    Novel(
      title: 'Le Ventre de l\'Atlantique',
      author: 'Fatou Diome',
      downloads: '432',
      category: 'Roman',
    ),
    Novel(
      title: 'L\'Étrange Destin de Wangrin',
      author: 'Amadou Hampâté Bâ',
      downloads: '389',
      category: 'Roman',
    ),
    Novel(
      title: 'La Grève des Bàttu',
      author: 'Aminata Sow Fall',
      downloads: '298',
      category: 'Roman',
    ),
    Novel(
      title: 'Les Contes d\'Amadou Koumba',
      author: 'Birago Diop',
      downloads: '512',
      category: 'Contes',
    ),
  ];

  final List<DocumentCategory> categories = [
    DocumentCategory(
      name: 'Sciences et Technologies',
      icon: LucideIcons.folder,
      documents: [
        Document(
          title: 'Guide de programmation Python',
          type: 'PDF',
          sizeValue: '2.4',
          sizeUnit: 'MB',
          downloads: '245',
        ),
        Document(
          title: 'Formulaire de Mathématiques',
          type: 'PDF',
          sizeValue: '1.8',
          sizeUnit: 'MB',
          downloads: '389',
        ),
        Document(
          title: 'TD Physique Quantique',
          type: 'PDF',
          sizeValue: '3.1',
          sizeUnit: 'MB',
          downloads: '156',
        ),
      ],
    ),
    DocumentCategory(
      name: 'Sciences Économiques',
      icon: LucideIcons.folder,
      documents: [
        Document(
          title: 'Manuel de Microéconomie',
          type: 'PDF',
          sizeValue: '5.2',
          sizeUnit: 'MB',
          downloads: '312',
        ),
        Document(
          title: 'Cours de Comptabilité Générale',
          type: 'PDF',
          sizeValue: '4.7',
          sizeUnit: 'MB',
          downloads: '278',
        ),
      ],
    ),
    DocumentCategory(
      name: 'Droit',
      icon: LucideIcons.folder,
      documents: [
        Document(
          title: 'Code Civil Sénégalais',
          type: 'PDF',
          sizeValue: '8.3',
          sizeUnit: 'MB',
          downloads: '421',
        ),
        Document(
          title: 'Introduction au Droit Constitutionnel',
          type: 'PDF',
          sizeValue: '3.9',
          sizeUnit: 'MB',
          downloads: '298',
        ),
      ],
    ),
  ];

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
              _buildHeader(),
              const SizedBox(height: 32),
              _buildTabs(),
              const SizedBox(height: 24),
              _buildSearchCard(),
              const SizedBox(height: 32),
              if (selectedTab == 'Par Filière')
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: categories.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 32),
                  itemBuilder: (context, index) {
                    return _buildCategorySection(categories[index]);
                  },
                )
              else if (selectedTab == 'Romans')
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: novels.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    return _buildNovelCard(novels[index]);
                  },
                )
              else if (selectedTab == 'Bibliothèques')
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: physicalLibraries
                      .where((lib) =>
                          selectedRegion == 'Toutes les régions' ||
                          lib.region == selectedRegion)
                      .length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final filteredLibs = physicalLibraries
                        .where((lib) =>
                            selectedRegion == 'Toutes les régions' ||
                            lib.region == selectedRegion)
                        .toList();
                    return _buildPhysicalLibraryCard(filteredLibs[index]);
                  },
                )
              else
                Center(
                  child: Text(
                    'Contenu pour $selectedTab bientôt disponible',
                    style: GoogleFonts.outfit(color: const Color(0xFF6C757D)),
                  ),
                ),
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
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'EtudiantSN',
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF031023),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Votre guide estudiantin au Sénégal',
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  color: const Color(0xFF6C757D),
                ),
              ),
            ],
          ),
        ),
        _buildLanguageSelector(),
      ],
    );
  }

  Widget _buildLanguageSelector() {
    return PopupMenuButton<String>(
      offset: const Offset(0, 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      itemBuilder: (context) => [
        _buildLanguageItem('Français', 'fr', true),
        _buildLanguageItem('العربية', 'ar', false),
        _buildLanguageItem('English', 'en', false),
      ],
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE9ECEF)),
        ),
        child:
            const Icon(LucideIcons.globe, size: 20, color: Color(0xFF031023)),
      ),
    );
  }

  PopupMenuItem<String> _buildLanguageItem(
      String label, String value, bool isSelected) {
    return PopupMenuItem<String>(
      value: value,
      height: 32,
      padding: EdgeInsets.zero,
      child: Container(
        width: 110,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFEDF2FF) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF031023),
          ),
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: [
            _buildTabItem('Par Filière', LucideIcons.folder),
            _buildTabItem('Romans', LucideIcons.book),
            _buildTabItem('Bibliothèques', LucideIcons.library),
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem(String label, IconData icon) {
    final isSelected = selectedTab == label;
    return GestureDetector(
      onTap: () => setState(() => selectedTab = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withAlpha((0.05 * 255).round()),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  )
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected
                  ? const Color(0xFF031023)
                  : const Color(0xFF6C757D),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected
                    ? const Color(0xFF031023)
                    : const Color(0xFF6C757D),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE9ECEF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (selectedTab == 'Bibliothèques') ...[
                const Icon(LucideIcons.library,
                    size: 20, color: Color(0xFF031023)),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  selectedTab == 'Par Filière'
                      ? 'Documents par Filière'
                      : selectedTab == 'Romans'
                          ? 'Bibliothèque Numérique'
                          : 'Bibliothèques Physiques Partenaires',
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF031023),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            selectedTab == 'Par Filière'
                ? 'Accédez aux ressources académiques par domaine d\'étude'
                : selectedTab == 'Romans'
                    ? 'Romans, contes et œuvres littéraires africaines'
                    : 'Bibliothèques proches des établissements avec lesquelles nous avons des partenariats',
            style: GoogleFonts.outfit(
              fontSize: 12,
              color: const Color(0xFF6C757D),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F3F5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(LucideIcons.search,
                    size: 16, color: Color(0xFFADB5BD)),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    onChanged: (v) => setState(() => searchQuery = v),
                    decoration: InputDecoration(
                      hintText: selectedTab == 'Par Filière'
                          ? 'Rechercher un document...'
                          : selectedTab == 'Romans'
                              ? 'Rechercher un livre...'
                              : 'Rechercher une bibliothèque...',
                      hintStyle: GoogleFonts.outfit(
                        color: const Color(0xFFADB5BD),
                        fontSize: 12,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    style: GoogleFonts.outfit(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          if (selectedTab == 'Bibliothèques') ...[
            const SizedBox(height: 12),
            PopupMenuButton<String>(
              initialValue: selectedRegion,
              onSelected: (String region) {
                setState(() => selectedRegion = region);
              },
              offset: const Offset(0, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F3F5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedRegion == 'Toutes les régions'
                          ? 'Toutes les régions (${physicalLibraries.length})'
                          : '$selectedRegion (${physicalLibraries.where((lib) => lib.region == selectedRegion).length})',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF031023),
                      ),
                    ),
                    const Icon(LucideIcons.chevronDown,
                        size: 16, color: Color(0xFFADB5BD)),
                  ],
                ),
              ),
              itemBuilder: (BuildContext context) {
                final regions = [
                  'Toutes les régions',
                  ...physicalLibraries.map((lib) => lib.region).toSet().toList()
                ];
                return regions.map((String region) {
                  final isSelected = selectedRegion == region;
                  final count = region == 'Toutes les régions'
                      ? physicalLibraries.length
                      : physicalLibraries
                          .where((lib) => lib.region == region)
                          .length;
                  return PopupMenuItem<String>(
                    value: region,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '$region ($count)',
                            style: GoogleFonts.outfit(
                              fontSize: 13,
                              color: isSelected
                                  ? const Color(0xFF031023)
                                  : const Color(0xFF495057),
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                          if (isSelected)
                            const Icon(LucideIcons.check,
                                size: 16, color: Color(0xFFADB5BD)),
                        ],
                      ),
                    ),
                  );
                }).toList();
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCategorySection(DocumentCategory cat) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE9ECEF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(cat.icon, size: 20, color: const Color(0xFF228BE6)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cat.name,
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF031023),
                      ),
                    ),
                    Text(
                      '${cat.documents.length} documents disponibles',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: const Color(0xFF6C757D),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: cat.documents.length,
            separatorBuilder: (context, index) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              return _buildDocumentCard(cat.documents[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPhysicalLibraryCard(PhysicalLibrary lib) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE9ECEF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF7950F2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(LucideIcons.library,
                    color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            lib.name,
                            style: GoogleFonts.outfit(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF031023),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE6FCF5),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFFC3FAE8)),
                          ),
                          child: Text(
                            lib.priceRange,
                            style: GoogleFonts.outfit(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF087F5B),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      lib.description,
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: const Color(0xFF6C757D),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(LucideIcons.navigation,
                            size: 14, color: Color(0xFFA855F7)),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            lib.address,
                            style: GoogleFonts.outfit(
                              fontSize: 11,
                              color: const Color(0xFF6C757D),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(LucideIcons.building,
                  size: 14, color: Color(0xFFADB5BD)),
              const SizedBox(width: 8),
              Text(
                'Proche de:',
                style: GoogleFonts.outfit(
                    fontSize: 11, color: const Color(0xFF6C757D)),
              ),
              const SizedBox(width: 8),
              ...lib.nearbySchools
                  .map((school) => Container(
                        margin: const EdgeInsets.only(right: 6),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F3F5),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: const Color(0xFFE9ECEF)),
                        ),
                        child: Text(
                          school,
                          style: GoogleFonts.outfit(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF031023)),
                        ),
                      ))
                  .toList(),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Divider(height: 1, color: Color(0xFFE9ECEF)),
          ),
          _buildInfoRow(LucideIcons.clock, lib.hours),
          const SizedBox(height: 8),
          _buildInfoRow(LucideIcons.phone, lib.phone),
          const SizedBox(height: 8),
          _buildInfoRow(LucideIcons.mail, lib.email),
          const SizedBox(height: 20),
          Text(
            'Services disponibles :',
            style: GoogleFonts.outfit(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF031023),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: lib.services
                .map((service) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F3F5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        service,
                        style: GoogleFonts.outfit(
                            fontSize: 11, color: const Color(0xFF031023)),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 24),
          _buildActionRow(LucideIcons.dollarSign, 'Détails des Tarifs'),
          const Divider(height: 24, color: Color(0xFFF1F3F5)),
          _buildActionRow(
              LucideIcons.clipboardList, 'Modalités d\'Inscription'),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: const Color(0xFFA855F7)),
        const SizedBox(width: 12),
        Text(
          text,
          style:
              GoogleFonts.outfit(fontSize: 12, color: const Color(0xFF031023)),
        ),
      ],
    );
  }

  Widget _buildActionRow(IconData icon, String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: const Color(0xFFA855F7)),
            const SizedBox(width: 12),
            Text(
              title,
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF031023),
              ),
            ),
          ],
        ),
        const Icon(LucideIcons.chevronDown, size: 16, color: Color(0xFFADB5BD)),
      ],
    );
  }

  Widget _buildNovelCard(Novel novel) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE9ECEF)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFA855F7), Color(0xFFEC4899)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child:
                const Icon(LucideIcons.bookOpen, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  novel.title,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF031023),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  novel.author,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: const Color(0xFF6C757D),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F0FF),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        novel.category,
                        style: GoogleFonts.outfit(
                          fontSize: 10,
                          color: const Color(0xFF7950F2),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F9FA),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFE9ECEF)),
                      ),
                      child: Row(
                        children: [
                          const Icon(LucideIcons.download,
                              size: 14, color: Color(0xFF031023)),
                          const SizedBox(width: 8),
                          Text(
                            novel.downloads,
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF031023),
                            ),
                          ),
                        ],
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

  Widget _buildDocumentCard(Document doc) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE9ECEF)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDF2FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(LucideIcons.fileText,
                    color: Color(0xFF228BE6), size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(right: 60), // Space for button
                      child: Text(
                        doc.title,
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF031023),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doc.type,
                          style: GoogleFonts.outfit(
                            fontSize: 10,
                            color: const Color(0xFF6C757D),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              doc.sizeValue,
                              style: GoogleFonts.outfit(
                                fontSize: 10,
                                color: const Color(0xFF6C757D),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              doc.sizeUnit,
                              style: GoogleFonts.outfit(
                                fontSize: 9,
                                color: const Color(0xFF6C757D),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              doc.downloads,
                              style: GoogleFonts.outfit(
                                fontSize: 10,
                                color: const Color(0xFF6C757D),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'téléchargements',
                              style: GoogleFonts.outfit(
                                fontSize: 9,
                                color: const Color(0xFF6C757D),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: -10,
          top: 0,
          bottom: 0,
          child: Center(
            child: _buildDownloadButton(),
          ),
        ),
      ],
    );
  }

  Widget _buildDownloadButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF031023),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.download, color: Colors.white, size: 14),
          const SizedBox(width: 6),
          Text(
            'Télé.',
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class DocumentCategory {
  final String name;
  final IconData icon;
  final List<Document> documents;

  DocumentCategory(
      {required this.name, required this.icon, required this.documents});
}

class Document {
  final String title;
  final String type;
  final String sizeValue;
  final String sizeUnit;
  final String downloads;

  Document({
    required this.title,
    required this.type,
    required this.sizeValue,
    required this.sizeUnit,
    required this.downloads,
  });
}

class Novel {
  final String title;
  final String author;
  final String downloads;
  final String category;

  Novel({
    required this.title,
    required this.author,
    required this.downloads,
    required this.category,
  });
}

class PhysicalLibrary {
  final String name;
  final String region;
  final String description;
  final String address;
  final String priceRange;
  final List<String> nearbySchools;
  final String hours;
  final String phone;
  final String email;
  final List<String> services;

  PhysicalLibrary({
    required this.name,
    required this.region,
    required this.description,
    required this.address,
    required this.priceRange,
    required this.nearbySchools,
    required this.hours,
    required this.phone,
    required this.email,
    required this.services,
  });
}
