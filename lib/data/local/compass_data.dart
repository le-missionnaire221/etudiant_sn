import 'package:etudiant_sn/models/models.dart';

/// Local mock data for the Compass screen.
/// When the backend is ready, these will be replaced by API calls.
class CompassData {
  CompassData._();

  static const List<EmergencyNumber> emergencies = [
    EmergencyNumber(
        name: 'Police Secours',
        number: '17',
        description: 'Urgences policières'),
    EmergencyNumber(
        name: 'Sapeurs Pompiers',
        number: '18',
        description: 'Incendies et accidents'),
    EmergencyNumber(
        name: 'SAMU', number: '15', description: 'Urgences médicales'),
    EmergencyNumber(
        name: 'Gendarmerie',
        number: '800 00 20 20',
        description: 'Numéro vert gendarmerie'),
    EmergencyNumber(
        name: 'SOS Médecins',
        number: '33 889 15 15',
        description: 'Consultations médicales d\'urgence'),
    EmergencyNumber(
        name: 'SOS Pharmacie',
        number: '33 860 10 10',
        description: 'Pharmacies de garde'),
  ];

  static const List<AssociationMember> aseetsMembers = [
    AssociationMember(
        name: 'Youssouf Souleyman Arim',
        role: 'Président(e)',
        phone: '+221 77 817 15 02',
        email: 'president@aseets.sn'),
    AssociationMember(
        name: 'Vice-Président(e)',
        role: 'Vice-Président(e)',
        email: 'vicepresident@aseets.sn'),
    AssociationMember(
        name: 'Mbaiamne Mbaihilame',
        role: 'Secrétaire Général(e)',
        phone: '+221 78 188 02 85',
        email: 'sg@aseets.sn'),
    AssociationMember(
        name: 'Maxime Beguy Djinodji',
        role: 'Secrétaire Général Adjoint(e)',
        phone: '+221 77 140 76 74'),
    AssociationMember(
        name: 'Bichara Bakhit Aware',
        role: 'Chargé(e) des Finances et Matériels',
        email: 'finances@aseets.sn'),
    AssociationMember(
        name: 'Chargé(e) des Finances et Matériels Adjoint(e)',
        role: 'Chargé(e) des Finances et Matériels Adjoint(e)',
        email: 'finances-adjoint@aseets.sn'),
    AssociationMember(
        name: 'Saad Mahamat Idjemi',
        role: 'Chargé(e) des Affaires Culturelles et Sportives',
        phone: '+221 77 664 52 43',
        email: 'culture-sport@aseets.sn'),
    AssociationMember(
        name: 'Amine Ahmat Mahadjir',
        role: 'Chargé(e) des Affaires Culturelles et Sportives Adjoint(e)',
        phone: '+221 78 016 54 01',
        email: 'culture-sport-adjoint@aseets.sn'),
    AssociationMember(
        name: 'Linda Ngana',
        role: 'Chargée des Affaires Académiques et Sociales',
        phone: '+221 78 734 89 23',
        email: 'academique@aseets.sn'),
    AssociationMember(
        name: 'Togou',
        role: 'Chargé(e) des Affaires Académiques et Sociales Adjoint(e)',
        phone: '+221 78 755 84 42',
        email: 'academique-adjoint@aseets.sn'),
    AssociationMember(
        name: 'Vanessa Madjilem Togbé',
        role: 'Chargée de Communication et des Relations Extérieures',
        phone: '+221 77 734 85 80',
        email: 'communication@aseets.sn'),
    AssociationMember(
        name: 'Aboubakar Mahamoud Salah',
        role: 'Chargé de Communication et des Relations Extérieures',
        phone: '+221 77 756 67 34',
        email: 'communication2@aseets.sn'),
  ];

  /// Administrative guide data for cards.
  static const Map<String, Map<String, List<String>>> carteDeSejourGuide = {
    'Documents requis': {
      'items': [
        'Passeport en cours de validité',
        'Attestation d\'inscription universitaire',
        'Certificat de résidence',
        '4 photos d\'identité récentes',
        'Justificatif de ressources (attestation de bourse ou justificatif financier)',
        'Certificat médical délivré par un médecin agréé',
        'Extrait de casier judiciaire du pays d\'origine',
      ],
    },
    'Procédure': {
      'items': [
        'Rassembler tous les documents requis',
        'Se rendre à la Direction de la Police de l\'Air et des Frontières (PAF)',
        'Déposer le dossier complet au guichet des étudiants',
        'Payer les frais de dossier (environ 50 000 FCFA)',
        'Récupérer le récépissé de dépôt',
        'Attendre la convocation (délai : 2 à 4 semaines)',
        'Retirer la carte de séjour sur présentation du récépissé',
      ],
    },
    'Informations importantes': {
      'items': [
        'La demande doit être faite dans les 3 mois suivant l\'arrivée',
        'La carte est valable 1 an et renouvelable',
        'Coût approximatif : 10 000 FCFA (pour étudiants)',
      ],
    },
  };
}
