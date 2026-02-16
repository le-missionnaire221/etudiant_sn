import '../../models/models.dart';

class ReadingData {
  ReadingData._();

  static final List<ReadingClub> clubs = [
    ReadingClub(
      title: 'Club Littérature Africaine',
      organizer: 'Aminata Diop',
      memberCount: 24,
      isOrganizer: false,
      nextSession: Session(
        date: '15 janvier 2026 à 18:00',
        topic: 'L\'aventure ambiguë - Cheikh Hamidou Kane',
      ),
      participants: [
        Participant(name: 'Aminata Diop', initials: 'AD', status: 'Inscrit'),
        Participant(name: 'Moussa Faye', initials: 'MF', status: 'Inscrit'),
        Participant(name: 'Samba Gueye', initials: 'SG', status: 'Inscrit'),
        Participant(name: 'Samba Gueye', initials: 'SG', status: 'Inscrit'),
        Participant(name: 'Samba Gueye', initials: 'SG', status: 'Inscrit'),
      ],
    ),
    ReadingClub(
      title: 'Cercle de Philosophie',
      organizer: 'Modou Kane',
      memberCount: 15,
      isOrganizer: true,
      nextSession: Session(
        date: '20 janvier 2026 à 17:00',
        topic: 'La République - Platon',
      ),
    ),
    ReadingClub(
      title: 'Poésie et Slam',
      organizer: 'Fatou Sow',
      memberCount: 32,
      isOrganizer: false,
    ),
  ];
}
