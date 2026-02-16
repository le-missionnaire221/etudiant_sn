import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

class HousingScreen extends StatefulWidget {
  const HousingScreen({super.key});

  @override
  State<HousingScreen> createState() => _HousingScreenState();
}

class _HousingScreenState extends State<HousingScreen> {
  String selectedSchool = 'Toutes les écoles';
  String selectedType = 'Tous les types';

  final List<HousingListing> listings = [
    HousingListing(
      title: 'Chambre meublée proche UCAD',
      location: 'Fann Résidence, Dakar',
      type: 'Chambre',
      price: '45 000',
      bedroomCount: 1,
      bathroomCount: 1,
      agency: 'Immobilier Dakar Plus',
      amenities: ['Meublé', 'WiFi', 'Climatisation'],
      nearbySchools: ['UCAD', 'ESP'],
      phone: '+221 77 123 45 67',
    ),
    HousingListing(
      title: 'Appartement 2 pièces à Mermoz',
      location: 'Mermoz, Dakar',
      type: 'Appartement',
      price: '150 000',
      bedroomCount: 2,
      bathroomCount: 1,
      agency: 'SN Logement',
      amenities: ['Parking', 'Sécurité 24h', 'Cuisine équipée'],
      nearbySchools: ['Saint Christopher'],
      phone: '+221 33 890 12 34',
    ),
    HousingListing(
      title: 'Studio étudiant à Liberté 6',
      location: 'Liberté 6, Dakar',
      type: 'Studio',
      price: '65 000',
      bedroomCount: 1,
      bathroomCount: 1,
      agency: 'Espace Habitat',
      amenities: ['Meublé', 'Internet', 'Eau comprise'],
      nearbySchools: ['ESTM'],
      phone: '+221 78 345 67 89',
    ),
    HousingListing(
      title: 'Chambre en colocation Sacré-Cœur',
      location: 'Sacré-Cœur, Dakar',
      type: 'Chambre',
      price: '35 000',
      bedroomCount: 1,
      bathroomCount: 1,
      agency: 'Coloc Sénégal',
      amenities: ['Colocation', 'WiFi', 'Charges incluses'],
      nearbySchools: ['HECM', 'ISM'],
      phone: '+221 70 987 65 43',
    ),
    HousingListing(
      title: 'F3 moderne à Almadies',
      location: 'Almadies, Dakar',
      type: 'Appartement',
      price: '250 000',
      bedroomCount: 3,
      bathroomCount: 2,
      agency: 'Immobilier Dakar Plus',
      amenities: ['Neuf', 'Piscine', 'Gardien', 'Parking'],
      nearbySchools: ['IAM', 'Euromed'],
      phone: '+221 77 123 45 67',
    ),
    HousingListing(
      title: 'Chambre confortable à Ouakam',
      location: 'Ouakam, Dakar',
      type: 'Chambre',
      price: '40 000',
      bedroomCount: 1,
      bathroomCount: 1,
      agency: 'SN Logement',
      amenities: ['Meublé', 'Proche plage', 'WiFi'],
      nearbySchools: ['UCAO'],
      phone: '+221 33 890 12 34',
    ),
    HousingListing(
      title: 'Chambre près ESP Dakar',
      location: 'Fann, Dakar',
      type: 'Chambre',
      price: '48 000',
      bedroomCount: 1,
      bathroomCount: 1,
      agency: 'Immobilier Dakar Plus',
      amenities: ['Meublé', 'WiFi', 'Calme'],
      nearbySchools: ['ESP', 'UCAD'],
      phone: '+221 77 123 45 67',
    ),
    HousingListing(
      title: 'F2 confortable à Plateau',
      location: 'Plateau, Dakar',
      type: 'Appartement',
      price: '120 000',
      bedroomCount: 2,
      bathroomCount: 1,
      agency: 'SN Logement',
      amenities: ['Meublé', 'Centre-ville', 'Transports'],
      nearbySchools: ['Euromed', 'ESTM'],
      phone: '+221 33 890 12 34',
    ),
    HousingListing(
      title: 'Studio résidence VDN',
      location: 'VDN, Dakar',
      type: 'Studio',
      price: '70 000',
      bedroomCount: 1,
      bathroomCount: 1,
      agency: 'Coloc Sénégal',
      amenities: ['Résidence', 'Piscine', 'Salle sport'],
      nearbySchools: ['Batisup', 'ESMT'],
      phone: '+221 77 456 78 90',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredListings = listings.where((house) {
      final schoolMatch = selectedSchool == 'Toutes les écoles' ||
          house.nearbySchools.contains(selectedSchool);
      final typeMatch =
          selectedType == 'Tous les types' || house.type == selectedType;
      return schoolMatch && typeMatch;
    }).toList();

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
              _buildSearchCard(),
              const SizedBox(height: 32),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredListings.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return _buildHousingCard(filteredListings[index]);
                },
              ),
              const SizedBox(height: 32),
              _buildPartnerCard(),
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
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF031023),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Votre guide estudiantin au Sénégal',
                style: GoogleFonts.outfit(
                  fontSize: 14,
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
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      color: Colors.white,
      elevation: 4,
      onSelected: (String language) {},
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        PopupMenuItem<String>(
          value: 'fr',
          height: 32,
          padding: EdgeInsets.zero,
          child: Container(
            width: 110,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFEDF2FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'Français',
              style: GoogleFonts.outfit(
                fontSize: 12,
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
                fontSize: 12,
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
                fontSize: 12,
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
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE9ECEF)),
        ),
        child:
            const Icon(LucideIcons.globe, size: 20, color: Color(0xFF031023)),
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
          Text(
            'Logement Étudiant',
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF031023),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Trouvez votre logement idéal proche de votre école',
            style: GoogleFonts.outfit(
              fontSize: 13,
              color: const Color(0xFF6C757D),
            ),
          ),
          const SizedBox(height: 24),
          _buildFilterInput(
              LucideIcons.search, 'Rechercher par localisation ou typ'),
          const SizedBox(height: 12),
          _buildSchoolFilter(),
          const SizedBox(height: 12),
          _buildTypeFilter(),
        ],
      ),
    );
  }

  Widget _buildTypeFilter() {
    final types = ['Tous les types', 'Chambre', 'Studio', 'Appartement'];

    return PopupMenuButton<String>(
      initialValue: selectedType,
      onSelected: (String type) {
        setState(() {
          selectedType = type;
        });
      },
      offset: const Offset(0, 48),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 4,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF1F3F5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              selectedType,
              style: GoogleFonts.outfit(
                fontSize: 13,
                color: const Color(0xFF031023),
                fontWeight: FontWeight.w500,
              ),
            ),
            const Icon(LucideIcons.chevronDown,
                size: 18, color: Color(0xFFADB5BD)),
          ],
        ),
      ),
      itemBuilder: (BuildContext context) {
        return types.map((String type) {
          final isSelected = selectedType == type;
          return PopupMenuItem<String>(
            value: type,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  type,
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    color: isSelected
                        ? const Color(0xFF031023)
                        : const Color(0xFF495057),
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                if (isSelected)
                  const Icon(LucideIcons.check,
                      size: 16, color: Color(0xFFADB5BD)),
              ],
            ),
          );
        }).toList();
      },
    );
  }

  Widget _buildSchoolFilter() {
    final schools = [
      'Toutes les écoles',
      'UCAD',
      'ESP',
      'ESTM',
      'UCAO',
      'Saint Christopher',
      'Euromed',
      'IPFormed',
      'ISM',
      'ESMT',
      'Batisup',
      'USDD',
      'HECM',
      'IAM'
    ];

    return PopupMenuButton<String>(
      initialValue: selectedSchool,
      onSelected: (String school) {
        setState(() {
          selectedSchool = school;
        });
      },
      offset: const Offset(0, 48),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 4,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF1F3F5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              selectedSchool,
              style: GoogleFonts.outfit(
                fontSize: 13,
                color: const Color(0xFF031023),
                fontWeight: FontWeight.w500,
              ),
            ),
            const Icon(LucideIcons.chevronDown,
                size: 18, color: Color(0xFFADB5BD)),
          ],
        ),
      ),
      itemBuilder: (BuildContext context) {
        return schools.map((String school) {
          final isSelected = selectedSchool == school;
          return PopupMenuItem<String>(
            value: school,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  school,
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    color: isSelected
                        ? const Color(0xFF031023)
                        : const Color(0xFF495057),
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                if (isSelected)
                  const Icon(LucideIcons.check,
                      size: 16, color: Color(0xFFADB5BD)),
              ],
            ),
          );
        }).toList();
      },
    );
  }

  Widget _buildFilterInput(IconData icon, String hint) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFFADB5BD)),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: GoogleFonts.outfit(
                  color: const Color(0xFF6C757D),
                  fontSize: 13,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
              style: GoogleFonts.outfit(fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHousingCard(HousingListing house) {
    return Container(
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F3F5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  house.type,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF495057),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    house.price,
                    style: GoogleFonts.outfit(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF228BE6),
                    ),
                  ),
                  Text(
                    'FCFA/mois',
                    style: GoogleFonts.outfit(
                      fontSize: 10,
                      color: const Color(0xFF6C757D),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            house.title,
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF031023),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(LucideIcons.mapPin,
                  size: 14, color: Color(0xFFADB5BD)),
              const SizedBox(width: 6),
              Text(
                house.location,
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: const Color(0xFF6C757D),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _buildFeature(LucideIcons.bed, '${house.bedroomCount} chambre'),
              const SizedBox(width: 20),
              _buildFeature(
                  LucideIcons.bath, '${house.bathroomCount} salle de bain'),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: house.amenities
                .map((amenity) => _buildAmenityTag(amenity))
                .toList(),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Text(
                'Proche de:',
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  color: const Color(0xFF6C757D),
                ),
              ),
              const SizedBox(width: 12),
              ...house.nearbySchools.map((school) => _buildSchoolBadge(school)),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(height: 1, color: Color(0xFFE9ECEF)),
          ),
          Row(
            children: [
              const Icon(LucideIcons.building2,
                  size: 16, color: Color(0xFFADB5BD)),
              const SizedBox(width: 12),
              Text(
                house.agency,
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF031023),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: Material(
                  color: const Color(0xFF228BE6),
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(LucideIcons.calendar,
                              color: Colors.white, size: 16),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              'Réserver à distance',
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 1,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE9ECEF)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(LucideIcons.phone,
                          color: Color(0xFF495057), size: 16),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          'Contacter',
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF495057),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            house.phone,
            style: GoogleFonts.outfit(
              fontSize: 12,
              color: const Color(0xFF6C757D),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeature(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFF6C757D)),
        const SizedBox(width: 8),
        Text(
          text,
          style: GoogleFonts.outfit(
            fontSize: 13,
            color: const Color(0xFF6C757D),
          ),
        ),
      ],
    );
  }

  Widget _buildAmenityTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE9ECEF)),
      ),
      child: Text(
        text,
        style: GoogleFonts.outfit(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF495057),
        ),
      ),
    );
  }

  Widget _buildSchoolBadge(String school) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFE6FCF5),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFC3FAE8)),
      ),
      child: Text(
        school,
        style: GoogleFonts.outfit(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF087F5B),
        ),
      ),
    );
  }

  Widget _buildPartnerCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF1FDF9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFC3FAE8)),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Color(0xFF087F5B),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  LucideIcons.home,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(
                      'Vous êtes une agence immobilière ?',
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF031023),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Devenez partenaire et gérez vos annonces directement sur notre plateforme. Profitez d\'un espace dédié pour publier vos offres de logement étudiant.',
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        color: const Color(0xFF495057),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Material(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        onTap: () {},
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFFE9ECEF)),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Devenir partenaire',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF031023),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class HousingListing {
  final String title;
  final String location;
  final String type;
  final String price;
  final int bedroomCount;
  final int bathroomCount;
  final String agency;
  final List<String> amenities;
  final List<String> nearbySchools;
  final String phone;

  HousingListing({
    required this.title,
    required this.location,
    required this.type,
    required this.price,
    required this.bedroomCount,
    required this.bathroomCount,
    required this.agency,
    required this.amenities,
    required this.nearbySchools,
    required this.phone,
  });
}
