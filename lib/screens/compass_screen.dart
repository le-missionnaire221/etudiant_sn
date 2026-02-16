import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/models.dart';
import '../core/utils/app_utils.dart';
import '../data/local/compass_data.dart';

class CompassScreen extends StatefulWidget {
  const CompassScreen({super.key});

  @override
  State<CompassScreen> createState() => _CompassScreenState();
}

class _CompassScreenState extends State<CompassScreen> {
  final List<EmergencyNumber> emergencies = [
    EmergencyNumber(
      name: 'Police Secours',
      number: '17',
      description: 'Urgences policières',
    ),
    EmergencyNumber(
      name: 'Sapeurs Pompiers',
      number: '18',
      description: 'Incendies et accidents',
    ),
    EmergencyNumber(
      name: 'SAMU',
      number: '15',
      description: 'Urgences médicales',
    ),
    EmergencyNumber(
      name: 'Gendarmerie',
      number: '800 00 20 20',
      description: 'Numéro vert gendarmerie',
    ),
    EmergencyNumber(
      name: 'SOS Médecins',
      number: '33 889 15 15',
      description: 'Consultations médicales d\'urgence',
    ),
    EmergencyNumber(
      name: 'SOS Pharmacie',
      number: '33 860 10 10',
      description: 'Pharmacies de garde',
    ),
  ];

  final List<AssociationMember> aseetsMembers = [
    AssociationMember(
      name: 'Youssouf Souleyman Arim',
      role: 'Président(e)',
      phone: '+221 77 817 15 02',
      email: 'president@aseets.sn',
    ),
    AssociationMember(
      name: 'Vice-Président(e)',
      role: 'Vice-Président(e)',
      email: 'vicepresident@aseets.sn',
    ),
    AssociationMember(
      name: 'Mbaiamne Mbaihilame',
      role: 'Secrétaire Général(e)',
      phone: '+221 78 188 02 85',
      email: 'sg@aseets.sn',
    ),
    AssociationMember(
      name: 'Maxime Beguy Djinodji',
      role: 'Secrétaire Général Adjoint(e)',
      phone: '+221 77 140 76 74',
    ),
    AssociationMember(
      name: 'Bichara Bakhit Aware',
      role: 'Chargé(e) des Finances et Matériels',
      email: 'finances@aseets.sn',
    ),
    AssociationMember(
      name: 'Chargé(e) des Finances et Matériels Adjoint(e)',
      role: 'Chargé(e) des Finances et Matériels Adjoint(e)',
      email: 'finances-adjoint@aseets.sn',
    ),
    AssociationMember(
      name: 'Saad Mahamat Idjemi',
      role: 'Chargé(e) des Affaires Culturelles et Sportives',
      phone: '+221 77 664 52 43',
      email: 'culture-sport@aseets.sn',
    ),
    AssociationMember(
      name: 'Amine Ahmat Mahadjir',
      role: 'Chargé(e) des Affaires Culturelles et Sportives Adjoint(e)',
      phone: '+221 78 016 54 01',
      email: 'culture-sport-adjoint@aseets.sn',
    ),
    AssociationMember(
      name: 'Linda Ngana',
      role: 'Chargée des Affaires Académiques et Sociales',
      phone: '+221 78 734 89 23',
      email: 'academique@aseets.sn',
    ),
    AssociationMember(
      name: 'Togou',
      role: 'Chargé(e) des Affaires Académiques et Sociales Adjoint(e)',
      phone: '+221 78 755 84 42',
      email: 'academique-adjoint@aseets.sn',
    ),
    AssociationMember(
      name: 'Vanessa Madjilem Togbé',
      role: 'Chargée de Communication et des Relations Extérieures',
      phone: '+221 77 734 85 80',
      email: 'communication@aseets.sn',
    ),
    AssociationMember(
      name: 'Aboubakar Mahamoud Salah',
      role: 'Chargé de Communication et des Relations Extérieures',
      phone: '+221 77 756 67 34',
      email: 'communication2@aseets.sn',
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
              _buildTitleSection(),
              const SizedBox(height: 24),
              _buildEmergencySection(),
              const SizedBox(height: 24),
              _buildAssociationSection(),
              const SizedBox(height: 32),
              _buildAdministrativeGuidesSection(),
              const SizedBox(height: 32),
              _buildEssentialServicesSection(),
              const SizedBox(height: 32),
              _buildSecuritySection(),
              const SizedBox(height: 32),
              _buildFooterSection(),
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

  Widget _buildTitleSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Boussole',
          style: GoogleFonts.outfit(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF031023),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Vos ressources essentielles pour naviguer au Sénégal',
          style: GoogleFonts.outfit(
            fontSize: 14,
            color: const Color(0xFF495057),
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildEmergencySection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5F5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
            color: const Color(0xFFC92A2A).withOpacity(0.18), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(LucideIcons.phone, color: Color(0xFFC92A2A), size: 20),
              const SizedBox(width: 12),
              Text(
                'Numéros d\'Urgence - Sénégal',
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFC92A2A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Numéros vitaux à conserver en cas d\'urgence',
            style: GoogleFonts.outfit(
              fontSize: 13,
              color: const Color(0xFFC92A2A),
            ),
          ),
          const SizedBox(height: 24),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: emergencies.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return _buildEmergencyCard(emergencies[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyCard(EmergencyNumber emergency) {
    return GestureDetector(
      onTap: () async {
        final Uri launchUri = Uri(
          scheme: 'tel',
          path: emergency.number.replaceAll(RegExp(r'\s+'), ''),
        );
        if (await canLaunchUrl(launchUri)) {
          await launchUrl(launchUri);
        } else {
          // Fallback or error handling if needed, though canLaunchUrl is usually enough
          debugPrint('Could not launch $launchUri');
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: const Color(0xFFC92A2A).withOpacity(0.15), width: 1.2),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: Color(0xFFE03131),
                shape: BoxShape.circle,
              ),
              child:
                  const Icon(LucideIcons.phone, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          emergency.name,
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF031023),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE03131),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          emergency.number,
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    emergency.description,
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
      ),
    );
  }

  Widget _buildAssociationSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4FF),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
            color: const Color(0xFF1C7ED6).withOpacity(0.18), width: 1.5),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(LucideIcons.users, color: Color(0xFF1C7ED6), size: 20),
              const SizedBox(width: 12),
              Text(
                'ASEETS',
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1C7ED6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Association des Stagiaires, Étudiants et Élèves Tchadiens au Sénégal',
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF1C7ED6),
            ),
          ),
          const SizedBox(height: 32),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: aseetsMembers.length,
            separatorBuilder: (context, index) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Divider(
                  height: 1, color: const Color(0xFF1C7ED6).withOpacity(0.1)),
            ),
            itemBuilder: (context, index) {
              return _buildMemberRow(aseetsMembers[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMemberRow(AssociationMember member) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            color: Color(0xFF339AF0),
            shape: BoxShape.circle,
          ),
          child: const Icon(LucideIcons.user, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                member.name,
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF031023),
                ),
              ),
              Text(
                member.role,
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF339AF0),
                ),
              ),
              if (member.phone != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(LucideIcons.phone,
                        size: 14, color: Color(0xFF6C757D)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        member.phone!,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          color: const Color(0xFF495057),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
              if (member.email != null) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(LucideIcons.mail,
                        size: 14, color: Color(0xFF6C757D)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        member.email!,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          color: const Color(0xFF495057),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAdministrativeGuidesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Guides Administratifs',
          style: GoogleFonts.outfit(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF031023),
          ),
        ),
        const SizedBox(height: 20),
        _buildGuideCard(
          title: 'Carte de Séjour',
          icon: LucideIcons.contact,
          color: const Color(0xFF1C7ED6),
          bgColor: const Color(0xFFE7F5FF),
          items: {
            'Documents requis': [
              'Passeport en cours de validité',
              'Attestation d\'inscription universitaire',
              'Certificat de résidence',
              '4 photos d\'identité récentes',
              'Justificatif de ressources (attestation de bourse ou justificatif financier)',
              'Certificat médical délivré par un médecin agréé',
              'Extrait de casier judiciaire du pays d\'origine',
            ],
            'Procédure': [
              'Rassembler tous les documents requis',
              'Se rendre à la Direction de la Police de l\'Air et des Frontières (PAF)',
              'Déposer le dossier complet au guichet des étudiants',
              'Payer les frais de dossier (environ 50 000 FCFA)',
              'Récupérer le récépissé de dépôt',
              'Attendre la convocation (délai : 2 à 4 semaines)',
              'Retirer la carte de séjour sur présentation du récépissé',
            ],
            'Informations importantes': [
              'La demande doit être faite dans les 3 mois suivant l\'arrivée',
              'La carte est valable 1 an et renouvelable',
              'Coût approximatif : 10 000 FCFA (pour étudiants)',
            ],
          },
        ),
        const SizedBox(height: 16),
        _buildGuideCard(
          title: 'Renouvellement Carte de Séjour',
          icon: LucideIcons.creditCard,
          color: const Color(0xFF087F5B),
          bgColor: const Color(0xFFE6FCF5),
          items: {
            'Quand renouveler ?': ['2 mois avant l\'expiration'],
            'Documents requis': [
              'Ancienne carte de séjour',
              'Certificat d\'inscription année en cours',
              'Justificatif de ressources',
            ],
            'Procédure': ['Dépôt à la police des étrangers'],
          },
        ),
        const SizedBox(height: 16),
        _buildGuideCard(
          title: 'Carte Consulaire',
          icon: LucideIcons.contact,
          color: const Color(0xFF7048E8),
          bgColor: const Color(0xFFF3F0FF),
          items: {
            'À quoi sert-elle ?': [
              'Prouve votre immatriculation au consulat',
              'Facilite les démarches administratives',
            ],
            'Documents requis': [
              'Passeport tchadien',
              'Carte d\'étudiant ou attestation',
              'Photos d\'identité',
            ],
            'Procédure': ['Se rendre au Consulat du Tchad à Dakar'],
          },
        ),
        const SizedBox(height: 16),
        _buildGuideCard(
          title: 'Carte ASEETS',
          icon: LucideIcons.contact,
          color: const Color(0xFFFD7E14),
          bgColor: const Color(0xFFFFF4E6),
          items: {
            'À quoi sert-elle ?': [
              'Membre de la communauté estudiantine',
              'Accès aux événements et aides de l\'association',
            ],
            'Documents requis': [
              'Fiche d\'adhésion remplie',
              'Cotisation annuelle',
              'Photo d\'identité',
            ],
            'Procédure': [
              'Contacter le bureau de l\'ASEETS (+221 77 888 99 00)'
            ],
          },
        ),
        const SizedBox(height: 16),
        _buildGuideCard(
          title: 'ASEETS - Notre Association',
          icon: LucideIcons.users,
          color: const Color(0xFF1C7ED6),
          bgColor: const Color(0xFFE7F5FF),
          items: {
            'Présentation': [
              'L\'Association des Stagiaires, Élèves et Étudiants Tchadiens au Sénégal',
            ],
            'Missions et Objectifs': [
              'Entraide et solidarité',
              'Promotion de la culture tchadienne',
              'Intégration académique et sociale',
            ],
            'Comment adhérer ?': ['Contacter le secrétariat général'],
            'Avantages': ['Réseautage, parrainage, activités culturelles'],
          },
        ),
      ],
    );
  }

  Widget _buildGuideCard({
    required String title,
    required IconData icon,
    required Color color,
    required Color bgColor,
    required Map<String, List<String>> items,
  }) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 4, color: color),
            Expanded(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: bgColor.withOpacity(0.5),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: bgColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(icon, color: color, size: 24),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            title,
                            style: GoogleFonts.outfit(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF031023),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFFE9ECEF)),
                          ),
                          child: Row(
                            children: [
                              const Icon(LucideIcons.download,
                                  size: 14, color: Color(0xFF495057)),
                              const SizedBox(width: 4),
                              Text(
                                'PDF',
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF495057),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  ...items.entries.map((entry) {
                    final label = entry.key;
                    final content = entry.value;
                    final index = items.keys.toList().indexOf(label);
                    return _buildGuideAccordionItem(label, content,
                        isLast: index == items.length - 1);
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGuideAccordionItem(String label, List<String> details,
      {bool isLast = false}) {
    return Container(
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(
                bottom: BorderSide(color: Color(0xFFF1F3F5)),
              ),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
          expansionTileTheme: const ExpansionTileThemeData(
            // Use collapsedIconColor and iconColor to control the arrow color
            collapsedIconColor: Color(0xFFADB5BD),
            iconColor: Color(0xFFADB5BD),
          ),
        ),
        child: ExpansionTile(
          title: Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF031023),
            ),
          ),
          // Removing manual trailing icon allows automatic rotation
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: details.asMap().entries.map((entry) {
                  final int idx = entry.key;
                  final String item = entry.value;
                  final bool isProcedure = label == 'Procédure';
                  final String prefix = isProcedure ? '${idx + 1}. ' : '• ';

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(prefix,
                            style: TextStyle(
                                fontSize: 13,
                                color: const Color(0xFF6C757D),
                                fontWeight: FontWeight.bold)),
                        Expanded(
                          child: Text(
                            item,
                            style: GoogleFonts.outfit(
                              fontSize: 13,
                              color: const Color(0xFF6C757D),
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEssentialServicesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Services Publics Essentiels',
          style: GoogleFonts.outfit(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF031023),
          ),
        ),
        const SizedBox(height: 20),
        _buildServiceCard(
          title: "SEN'EAU",
          subtitle: "Sénégalaise des Eaux - Distribution d'eau potable",
          icon: LucideIcons.droplets,
          color: const Color(0xFF15AABF),
          bgColor: const Color(0xFFE3FAFC),
          phones: [
            {
              'label': 'Service client (gratuit)',
              'number': '800 00 11 11',
              'color': const Color(0xFF22B8CF)
            },
            {
              'label': 'Standard',
              'number': '33 839 30 00',
              'color': const Color(0xFF22B8CF)
            },
            {
              'label': 'Urgences (fuites, pannes)',
              'number': '800 00 11 99',
              'color': const Color(0xFFE03131)
            },
          ],
          services: [
            'Abonnement et branchement au réseau d\'eau',
            'Paiement factures : agences, Orange Money, Wave, Wari',
            'Réclamations : fuites, coupures, surfacturation',
            'Relevé de compteur en ligne sur www.seneau.sn',
          ],
          tips: [
            'Vérifiez que le logement a un compteur individuel',
            'Relevez l\'index du compteur à votre arrivée',
            'Gardez tous les reçus de paiement',
            'Signalez rapidement toute fuite d\'eau',
          ],
        ),
        const SizedBox(height: 16),
        _buildServiceCard(
          title: "SENELEC",
          subtitle:
              "Société Nationale d'Électricité - Distribution d'électricité",
          icon: LucideIcons.zap,
          color: const Color(0xFFF59F00),
          bgColor: const Color(0xFFFFF9DB),
          codes: {
            'GÉNÉRAL': [
              {'code': '802', 'label': 'Date'},
              {'code': '803', 'label': 'Heure'},
            ],
            'COMPTEUR': [
              {'code': '804', 'label': 'Numéro du compteur'},
              {'code': '869', 'label': 'Puissance limite'},
              {'code': '808', 'label': 'Puissance instantanée'},
              {'code': '812', 'label': 'Annuler alarme'},
              {'code': '810', 'label': 'Valeur du découvert'},
            ],
            'CONSOMMATION': [
              {'code': '800', 'label': 'Conso totale'},
              {'code': '801', 'label': 'Crédit restant'},
              {'code': '813', 'label': 'Conso dernière 24h'},
              {'code': '814', 'label': 'Conso mois en cours'},
              {'code': '820', 'label': 'Conso mois précédent'},
              {'code': '817', 'label': 'Montant dernière recharge'},
              {'code': '811', 'label': 'Emprunt crédit'},
              {'code': '815', 'label': 'Date dernière recharge'},
              {'code': '816', 'label': 'Heure dernière recharge'},
              {'code': '820', 'label': 'Code dernière recharge'},
            ],
          },
          tips: [
            'Vérifiez le type de compteur (prépayé ou postpayé)',
            'Notez le numéro du compteur à votre arrivée',
            'Avec WOYOFAL : achetez vos jetons régulièrement',
            'Débranchez les appareils inutilisés pour économiser',
          ],
        ),
      ],
    );
  }

  Widget _buildServiceCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Color bgColor,
    List<Map<String, dynamic>>? phones,
    List<String>? services,
    List<String>? tips,
    Map<String, List<Map<String, String>>>? codes,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: bgColor.withOpacity(0.3),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color.withOpacity(0.25), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 12),
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF031023),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: GoogleFonts.outfit(
              fontSize: 13,
              color: const Color(0xFF495057),
              height: 1.4,
            ),
          ),
          if (phones != null && phones.isNotEmpty) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: color.withOpacity(0.15), width: 1.2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(LucideIcons.phoneCall, size: 16, color: color),
                      const SizedBox(width: 8),
                      Text(
                        'Numéros utiles',
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF031023),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...phones.map((phone) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color:
                                    (phone['color'] as Color).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: (phone['color'] as Color)
                                        .withOpacity(0.3)),
                              ),
                              child: Text(
                                phone['number'],
                                style: GoogleFonts.outfit(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: phone['color'],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                phone['label'],
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  color: const Color(0xFF495057),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )),
                ],
              ),
            ),
          ],
          if (services != null && services.isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: color.withOpacity(0.15), width: 1.2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Services disponibles',
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF031023),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...services.map((service) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Icon(Icons.circle, size: 4, color: color),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                service,
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  color: const Color(0xFF495057),
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )),
                ],
              ),
            ),
          ],
          if (codes != null && codes.isNotEmpty) ...[
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: color.withOpacity(0.15), width: 1.2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(LucideIcons.creditCard, size: 16, color: color),
                      const SizedBox(width: 8),
                      Text(
                        'Codes Compteur WOYOFAL',
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF031023),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Codes à taper sur votre compteur prépayé pour consulter les informations',
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: const Color(0xFF6C757D),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...codes.entries.map((section) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              vertical: 6, horizontal: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFC3FAE8),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            section.key,
                            style: GoogleFonts.outfit(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF099268),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...section.value.asMap().entries.map((entry) {
                          final int idx = entry.key;
                          final Map<String, String> item = entry.value;
                          final bool isEven = idx % 2 == 0;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: isEven
                                        ? const Color(0xFFE6FCF5)
                                        : const Color(0xFFF8F9FA),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: isEven
                                          ? const Color(0xFF63E6BE)
                                          : const Color(0xFFDEE2E6),
                                    ),
                                  ),
                                  child: Text(
                                    item['code']!,
                                    style: GoogleFonts.outfit(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: isEven
                                          ? const Color(0xFF087F5B)
                                          : const Color(0xFF495057),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    item['label']!,
                                    style: GoogleFonts.outfit(
                                      fontSize: 13,
                                      color: const Color(0xFF031023),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        const SizedBox(height: 12),
                      ],
                    );
                  }),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF9DB),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFFFEC99)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(LucideIcons.lightbulb,
                            size: 16, color: Color(0xFFF59F00)),
                        const SizedBox(width: 8),
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              style: GoogleFonts.outfit(
                                fontSize: 12,
                                color: const Color(0xFFE67700),
                                height: 1.4,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Comment faire : ',
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const TextSpan(
                                  text:
                                      'Tapez le code sur le clavier de votre compteur WOYOFAL puis appuyez sur "Entrée" pour voir l\'information demandée.',
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (tips != null && tips.isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: color.withOpacity(0.2), width: 1.2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text('💡', style: TextStyle(fontSize: 16)),
                      const SizedBox(width: 8),
                      Text(
                        'Conseils pour étudiants',
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...tips.map((tip) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('✓ ',
                                style: TextStyle(fontSize: 12, color: color)),
                            Expanded(
                              child: Text(
                                tip,
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  color: color,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSecuritySection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF9DB).withOpacity(0.4),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFFFD43B), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(LucideIcons.shieldAlert,
                  size: 24, color: Color(0xFFE67700)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Conseils de Sécurité et Vigilance',
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF5C3C00),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Protégez-vous des arnaques et adoptez les bonnes pratiques au quotidien',
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: const Color(0xFF8C5E00),
            ),
          ),
          const SizedBox(height: 24),
          _buildSecurityItem(
            title: 'Location de Logement',
            icon: LucideIcons.home,
            color: const Color(0xFF0ca678),
            bgColor: const Color(0xFFE6FCF5),
            content: RichText(
              text: TextSpan(
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: const Color(0xFF031023),
                  height: 1.5,
                ),
                children: [
                  TextSpan(
                    text: 'Ne payez jamais',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFE03131),
                    ),
                  ),
                  const TextSpan(
                      text: ' un courtier ou propriétaire sans obtenir une '),
                  TextSpan(
                    text: 'quittance de loyer officielle',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF0ca678),
                    ),
                  ),
                  const TextSpan(
                      text:
                          '. Visitez toujours le logement avant paiement. Exigez un reçu à chaque transaction. '),
                  TextSpan(
                    text: 'Refusez les sous-locations',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFE03131),
                    ),
                  ),
                  const TextSpan(
                      text:
                          ' : on vous loue une chambre dans un appartement sans contrat et vous pouvez être chassé à tout moment sans protection légale.'),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Divider(color: const Color(0xFFF0E0AD).withOpacity(0.5)),
          ),
          _buildSecurityItem(
            title: 'Sécurité Personnelle et Agressions',
            icon: LucideIcons.userX,
            color: const Color(0xFFE03131),
            bgColor: const Color(0xFFFFF5F5),
            content: RichText(
              text: TextSpan(
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: const Color(0xFF031023),
                  height: 1.5,
                ),
                children: [
                  TextSpan(
                    text: 'Restez vigilant !',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFE03131),
                    ),
                  ),
                  const TextSpan(
                      text:
                          ' Évitez les zones isolées la nuit. En cas d\'agression, '),
                  TextSpan(
                    text: 'composez le 17 (Police) immédiatement',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFE03131),
                    ),
                  ),
                  const TextSpan(
                      text:
                          '. Ne résistez jamais en cas de vol avec violence. Partagez votre localisation avec des proches lors de déplacements.'),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Divider(color: const Color(0xFFF0E0AD).withOpacity(0.5)),
          ),
          _buildSecurityItem(
            title: 'Jeux de Hasard et d\'Argent',
            icon: LucideIcons.alertTriangle,
            color: const Color(0xFFC92A2A),
            bgColor: const Color(0xFFFFF5F5),
            content: RichText(
              text: TextSpan(
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: const Color(0xFF031023),
                  height: 1.5,
                ),
                children: [
                  TextSpan(
                    text: 'Attention danger !',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFC92A2A),
                    ),
                  ),
                  const TextSpan(
                    text:
                        ' Les jeux de hasard (paris sportifs, loteries, casinos en ligne) peuvent créer une ',
                  ),
                  TextSpan(
                    text: 'dépendance grave',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFC92A2A),
                    ),
                  ),
                  const TextSpan(
                    text:
                        '. Risques : endettement, échec scolaire, isolement. Demandez de l\'aide si nécessaire.',
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Divider(color: const Color(0xFFF0E0AD).withOpacity(0.5)),
          ),
          _buildSecurityItem(
            title: 'Achat de Téléphone',
            icon: LucideIcons.shoppingCart,
            color: const Color(0xFFD9480F),
            bgColor: const Color(0xFFFFF4E6),
            content: Text(
              'Exigez toujours une facture officielle au nom de la boutique. Vérifiez que le nom sur la facture correspond au nom de l\'enseigne. Méfiez-vous des revendeurs sans point de vente physique identifiable.',
              style: GoogleFonts.outfit(
                fontSize: 13,
                color: const Color(0xFF031023),
                height: 1.5,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Divider(color: const Color(0xFFF0E0AD).withOpacity(0.5)),
          ),
          _buildSecurityItem(
            title: 'Achat d\'Ordinateur',
            icon: LucideIcons.laptop,
            color: const Color(0xFF1C7ED6),
            bgColor: const Color(0xFFE7F5FF),
            content: RichText(
              text: TextSpan(
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: const Color(0xFF031023),
                  height: 1.5,
                ),
                children: [
                  const TextSpan(text: 'Avant tout paiement, '),
                  TextSpan(
                    text: 'testez l\'appareil',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1C7ED6),
                    ),
                  ),
                  const TextSpan(
                      text:
                          ' et vérifiez qu\'il fonctionne correctement. Demandez la mise à jour des logiciels pour confirmer l\'authenticité. Privilégiez les boutiques reconnues avec garantie.'),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Divider(color: const Color(0xFFF0E0AD).withOpacity(0.5)),
          ),
          _buildSecurityItem(
            title: 'Achats en Ligne',
            icon: LucideIcons.creditCard,
            color: const Color(0xFF5F3DC4),
            bgColor: const Color(0xFFF3F0FF),
            content: RichText(
              text: TextSpan(
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: const Color(0xFF031023),
                  height: 1.5,
                ),
                children: [
                  const TextSpan(text: 'Privilégiez le '),
                  TextSpan(
                    text: 'paiement à la livraison',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF5F3DC4),
                    ),
                  ),
                  const TextSpan(
                      text:
                          '. Si paiement anticipé nécessaire, utilisez des plateformes sécurisées reconnues. Ne transférez jamais d\'argent sans garanties de réception du produit.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F0FF).withOpacity(0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE5DBFF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(LucideIcons.info, size: 24, color: Color(0xFF5F3DC4)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Un guide vivant et participatif',
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF031023),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Les informations présentées dans cette boussole sont régulièrement mises à jourafin de mieux servir les intérêts et les besoins des stagiaires, étudiants et élèves tchadiens au Sénégal.',
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: const Color(0xFF031023),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Votre expérience compte ! N\'hésitez pas à nous faire part de vos suggestions, remarques ou demandes d\'ajout d\'informations utiles. Ensemble, nous construisons un outil au service de notre communauté estudiantine.',
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: const Color(0xFF031023),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFE5DBFF).withOpacity(0.5),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFD0BFFF)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(LucideIcons.messageCircle,
                    size: 18, color: Color(0xFF5F3DC4)),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Contactez l\'ASEETS pour toute proposition d\'amélioration ou signalement d\'informations obsolètes. Votre contribution enrichit notre guide et aide les futurs étudiants.',
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      color: const Color(0xFF031023),
                      height: 1.5,
                      fontWeight: FontWeight.w500,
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

  Widget _buildSecurityItem({
    required String title,
    required IconData icon,
    required Color color,
    required Color bgColor,
    required Widget content,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 20, color: color),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              content,
            ],
          ),
        ),
      ],
    );
  }
}

class AssociationMember {
  final String name;
  final String role;
  final String? phone;
  final String? email;

  AssociationMember({
    required this.name,
    required this.role,
    this.phone,
    this.email,
  });
}

class EmergencyNumber {
  final String name;
  final String number;
  final String description;

  EmergencyNumber({
    required this.name,
    required this.number,
    required this.description,
  });
}
