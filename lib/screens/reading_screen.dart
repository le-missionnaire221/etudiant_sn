import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ReadingScreen extends StatefulWidget {
  const ReadingScreen({super.key});

  @override
  State<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen> {
  final List<ReadingClub> clubs = [
    ReadingClub(
      title: 'Club Littérature Africaine',
      organizer: 'Aminata Diop',
      memberCount: 24,
      isOrganizer: false,
      nextSession: Session(
        date: '15 janvier 2026 à 18:00',
        topic: 'Discussion: "Une si longue lettre" de Mariama Bâ',
      ),
    ),
    ReadingClub(
      title: 'Philosophie et Société',
      organizer: 'Moussa Ndiaye',
      memberCount: 18,
      isOrganizer: true,
      nextSession: Session(
        date: '18 janvier 2026 à 19:30',
        topic: 'Débat: Les philosophes africains contemporains',
      ),
      participants: [
        Participant(name: 'Aïcha Kane', initials: 'AK'),
        Participant(name: 'Ousmane Diallo', initials: 'OD'),
        Participant(name: 'Coumba Sy', initials: 'CS'),
        Participant(
          name: 'Babacar Ndoye',
          initials: 'BN',
          status: 'Perturbateur',
          statusColor: const Color(0xFFD63347),
        ),
      ],
    ),
    ReadingClub(
      title: 'Poésie & Slam',
      organizer: 'Fatou Sall',
      memberCount: 31,
      isOrganizer: false,
      nextSession: Session(
        date: '20 janvier 2026 à 17:00',
        topic: 'Atelier d\'écriture créative',
      ),
    ),
    ReadingClub(
      title: 'Livres de Science-Fiction',
      organizer: 'Ibrahima Fall',
      memberCount: 15,
      isOrganizer: false,
      nextSession: Session(
        date: '22 janvier 2026 à 20:00',
        topic: 'Discussion: Romans de science-fiction africaine',
      ),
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
              _buildPromotionCard(),
              const SizedBox(height: 32),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: clubs.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return _buildClubCard(clubs[index]);
                },
              ),
              const SizedBox(height: 32),
              _buildCreateClubCard(),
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
            child: const Icon(LucideIcons.globe,
                size: 20, color: Color(0xFF031023)),
          ),
        ),
      ],
    );
  }

  Widget _buildPromotionCard() {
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
            'Clubs de Lecture',
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF031023),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Rejoignez des débats littéraires en ligne avec vos camarades',
            style: GoogleFonts.outfit(
              fontSize: 13,
              color: const Color(0xFF6C757D),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClubCard(ReadingClub club) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: club.isOrganizer
            ? Border.all(color: const Color(0xFF228BE6), width: 1.5)
            : Border.all(color: const Color(0xFFE9ECEF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  club.title,
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF031023),
                  ),
                ),
              ),
              if (club.isOrganizer)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF031023),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Organisateur',
                    style: GoogleFonts.outfit(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Organisé par ${club.organizer}',
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: const Color(0xFF6C757D),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(LucideIcons.users, size: 16, color: Color(0xFF6C757D)),
              const SizedBox(width: 8),
              Text(
                '${club.memberCount} membres',
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: const Color(0xFF6C757D),
                ),
              ),
            ],
          ),
          if (club.nextSession != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F7FE),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Prochaine session',
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1864AB),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(LucideIcons.calendar,
                          size: 14, color: Color(0xFF228BE6)),
                      const SizedBox(width: 8),
                      Text(
                        club.nextSession!.date,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          color: const Color(0xFF1C7ED6),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    club.nextSession!.topic,
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      color: const Color(0xFF1971C2),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Material(
                    color: const Color(0xFF031023),
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(LucideIcons.video,
                                color: Colors.white, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              'Rejoindre la réunion',
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(LucideIcons.externalLink,
                                color: Colors.white, size: 14),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (club.isOrganizer && club.participants != null) ...[
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Divider(height: 1, color: Color(0xFFE9ECEF)),
            ),
            Text(
              'Gestion des participants',
              style: GoogleFonts.outfit(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF031023),
              ),
            ),
            const SizedBox(height: 16),
            ...club.participants!.map((p) => _buildParticipantRow(p)).toList(),
          ],
        ],
      ),
    );
  }

  Widget _buildParticipantRow(Participant p) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFFE9ECEF),
            child: Text(
              p.initials,
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF6C757D),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Row(
              children: [
                Text(
                  p.name,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    color: const Color(0xFF031023),
                  ),
                ),
                if (p.status != null) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: p.statusColor ?? const Color(0xFFD63347),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      p.status!,
                      style: GoogleFonts.outfit(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Icon(LucideIcons.user, size: 16, color: Color(0xFF031023)),
        ],
      ),
    );
  }

  Widget _buildCreateClubCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F5FF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5DBFF)),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Color(0xFF7950F2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  LucideIcons.users,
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
                      'Créer votre propre club',
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF031023),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Vous souhaitez organiser vos propres débats littéraires ? Contactez l\'administration pour devenir représentant d\'un nouveau club de lecture.',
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
                            'Demander l\'accès organisateur',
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

class ReadingClub {
  final String title;
  final String organizer;
  final int memberCount;
  final bool isOrganizer;
  final Session? nextSession;
  final List<Participant>? participants;

  ReadingClub({
    required this.title,
    required this.organizer,
    required this.memberCount,
    required this.isOrganizer,
    this.nextSession,
    this.participants,
  });
}

class Participant {
  final String name;
  final String initials;
  final String? status;
  final Color? statusColor;

  Participant({
    required this.name,
    required this.initials,
    this.status,
    this.statusColor,
  });
}

class Session {
  final String date;
  final String topic;

  Session({
    required this.date,
    required this.topic,
  });
}
