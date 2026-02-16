import 'package:lucide_icons/lucide_icons.dart';
import '../../models/models.dart';

class LibraryData {
  LibraryData._();

  static final List<PhysicalLibrary> physicalLibraries = [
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

  static final List<Novel> novels = [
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

  static final List<DocumentCategory> categories = [
    DocumentCategory(
      name: 'Sciences et Technologies',
      icon: LucideIcons.folder,
      documents: [
        LibraryDocument(
          title: 'Guide de programmation Python',
          type: 'PDF',
          sizeValue: '2.4',
          sizeUnit: 'MB',
          downloads: '245',
        ),
        LibraryDocument(
          title: 'Formulaire de Mathématiques',
          type: 'PDF',
          sizeValue: '1.8',
          sizeUnit: 'MB',
          downloads: '389',
        ),
        LibraryDocument(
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
        LibraryDocument(
          title: 'Manuel de Microéconomie',
          type: 'PDF',
          sizeValue: '5.2',
          sizeUnit: 'MB',
          downloads: '312',
        ),
        LibraryDocument(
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
        LibraryDocument(
          title: 'Code Civil Sénégalais',
          type: 'PDF',
          sizeValue: '8.3',
          sizeUnit: 'MB',
          downloads: '421',
        ),
        LibraryDocument(
          title: 'Introduction au Droit Constitutionnel',
          type: 'PDF',
          sizeValue: '3.9',
          sizeUnit: 'MB',
          downloads: '298',
        ),
      ],
    ),
  ];
}
