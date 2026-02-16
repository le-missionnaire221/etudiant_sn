import '../../models/models.dart';

class ActivityData {
  ActivityData._();

  static const List<Event> events = [
    Event(
      title: 'Excursion à l\'île de Gorée',
      tag: 'excursion',
      date: 'lundi 20 avril 2026',
      time: '08:00 - 18:00',
      location: 'Île de Gorée',
      phone: '+221 77 664 55 243',
      price: '5 000 FCFA',
      description:
          'Visite guidée de l\'île historique avec transport en ferry inclus',
      primaryActionLabel: 'Acheter Ticket',
      secondaryActionLabel: 'Itinéraire',
    ),
    Event(
      title: 'Tournoi Sportif Inter-universitaire',
      tag: 'sport',
      date: 'dimanche 10 mai 2026',
      time: '08:00 - 16:00',
      location: 'Stade Iba Mar Diop',
      phone: '+221 78 016 54 01',
      price: '',
      description: 'Compétitions de football, basketball et athlétisme',
      primaryActionLabel: '',
      secondaryActionLabel: 'Itinéraire',
    ),
    Event(
      title: 'Débats d\'Idées',
      tag: 'debat',
      date: 'lundi 25 mai 2026',
      time: '19:00 - 23:00',
      location: 'Institut Français de Dakar',
      phone: '+221 78 734 89 23',
      price: '',
      description:
          'Soirée de débats sur les enjeux contemporains avec des experts',
      primaryActionLabel: '',
      secondaryActionLabel: 'Itinéraire',
    ),
    Event(
      title: 'Concours d\'Éloquence',
      tag: 'concours',
      date: 'lundi 8 juin 2026',
      time: '10:00 - 13:00',
      location: 'FASTEF',
      phone: '+221 78 755 84 42',
      price: '',
      description: 'Compétition d\'art oratoire avec remise de prix',
      primaryActionLabel: '',
      secondaryActionLabel: 'Itinéraire',
    ),
    Event(
      title: 'Journée d\'Intégration - ASEETS',
      tag: 'orientation',
      date: 'mardi 15 décembre 2026',
      time: '09:00 - 17:00',
      location: 'Place du Souvenir',
      phone: '+221 77 734 85 80',
      price: '',
      description:
          'Rencontre avec les nouveaux étudiants et présentation des services universitaires',
      primaryActionLabel: '',
      secondaryActionLabel: 'Itinéraire',
    ),
  ];
}
