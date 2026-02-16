import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter/material.dart';
import '../../models/models.dart';

class SchoolData {
  SchoolData._();

  static final List<School> schools = [
    School(
      name: 'Université Cheikh Anta Diop (UCAD)',
      subtitle: 'Principale université du Sénégal',
      imageUrl:
          'https://i.pinimg.com/736x/73/3a/eb/733aeb4174d13cc9c0c0e7838d22f30d.jpg',
      address: 'Dakar, Fann',
      foundingDate: '1957',
      tuitionFees: 'Variable (25 000 - 50 000 FCFA)',
      accreditations: ['CAMES', 'ANAQ-SUP'],
      departments: [
        Department(
            name: 'Médecine',
            subtitle: 'Formation Médicale',
            imageUrl:
                'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?auto=format&fit=crop&q=80&w=800'),
        Department(
            name: 'Sciences',
            subtitle: 'Maths, Physique, Chimie',
            imageUrl:
                'https://images.unsplash.com/photo-1532094349884-543bc11b234d?auto=format&fit=crop&q=80&w=800'),
        Department(
            name: 'Lettres',
            subtitle: 'Sciences Humaines',
            imageUrl:
                'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?auto=format&fit=crop&q=80&w=800'),
        Department(
            name: 'Droit',
            subtitle: 'Juridique et Politique',
            imageUrl:
                'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?auto=format&fit=crop&q=80&w=800'),
      ],
      programs: [
        Program(
            name: 'Médecine Générale',
            icon: LucideIcons.stethoscope,
            color: Color(0xFF228BE6),
            badges: [
              {'label': 'Doctorat d\'État', 'icon': LucideIcons.award},
              {'label': '8 ans', 'icon': LucideIcons.clock}
            ]),
        Program(
            name: 'Pharmacie',
            icon: LucideIcons.flaskConical,
            color: Color(0xFFFAB005),
            badges: [
              {'label': 'Doctorat', 'icon': LucideIcons.award},
              {'label': '6 ans', 'icon': LucideIcons.clock}
            ]),
        Program(
            name: 'Droit Public',
            icon: LucideIcons.scale,
            color: Color(0xFFE03131),
            badges: [
              {'label': 'Master', 'icon': LucideIcons.award},
              {'label': '5 ans', 'icon': LucideIcons.clock}
            ]),
      ],
      contacts: [
        Contact(
            name: 'Maguette Diop',
            role: 'Président Amicale Médecine',
            phone: '+221 77 123 45 67',
            email: 'maguette.diop@ucad.edu.sn'),
        Contact(
            name: 'Ibrahima Fall',
            role: 'SG Amicale Sciences',
            phone: '+221 76 234 56 78',
            email: 'ibrahima.fall@ucad.edu.sn'),
      ],
    ),
    School(
      name: 'École Supérieure Polytechnique (ESP)',
      subtitle: 'Excellence en formation technique',
      imageUrl:
          'https://images.unsplash.com/photo-1562774053-701939374585?q=80&w=800',
      address: 'Dakar, Fann',
      foundingDate: '1964',
      tuitionFees: 'Variable (150 000 - 500 000 FCFA)',
      accreditations: ['CAMES', 'ANAQ-SUP', 'CGE'],
      departments: [
        Department(
            name: 'Génie Informatique',
            subtitle: 'Développement & Réseaux',
            imageUrl:
                'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?auto=format&fit=crop&q=80&w=800'),
        Department(
            name: 'Génie Civil',
            subtitle: 'BTP & Construction',
            imageUrl:
                'https://images.unsplash.com/photo-1503387762-592deb58ef4e?auto=format&fit=crop&q=80&w=800'),
        Department(
            name: 'Gestion',
            subtitle: 'Comptabilité & Finance',
            imageUrl:
                'https://images.unsplash.com/photo-1554224155-98406858d0be?auto=format&fit=crop&q=80&w=800'),
        Department(
            name: 'Génie Électrique',
            subtitle: 'Électronique & Automatisme',
            imageUrl:
                'https://images.unsplash.com/photo-1581092160562-40aa08e78837?auto=format&fit=crop&q=80&w=800'),
      ],
      programs: [
        Program(
            name: 'Diplôme Supérieur de Gestion',
            icon: LucideIcons.briefcase,
            color: Color(0xFF40C057),
            badges: [
              {'label': 'Bac+5', 'icon': LucideIcons.award},
              {'label': '5 ans', 'icon': LucideIcons.clock}
            ]),
        Program(
            name: 'Génie Logiciel',
            icon: LucideIcons.code,
            color: Color(0xFF7950F2),
            badges: [
              {'label': 'Ingénieur', 'icon': LucideIcons.award},
              {'label': '5 ans', 'icon': LucideIcons.clock}
            ]),
      ],
      contacts: [
        Contact(
            name: 'Aminata Sow',
            role: 'Présidente BDE',
            phone: '+221 77 345 67 89',
            email: 'aminata.sow@esp.sn'),
        Contact(
            name: 'Ousmane Ndiaye',
            role: 'Responsable Pédagogique',
            phone: '+221 70 456 78 90',
            email: 'ousmane.ndiaye@esp.sn'),
      ],
    ),
    School(
      name: 'ESTM (École Supérieure de Technologie et de Management)',
      subtitle: 'École privée de technologie et management',
      imageUrl:
          'https://images.unsplash.com/photo-1525921429573-05911ad2af6b?q=80&w=800',
      address: 'Dakar, Liberté 6',
      foundingDate: '2001',
      tuitionFees: '800 000 - 1 500 000 FCFA',
      accreditations: ['CAMES'],
      departments: [
        Department(
            name: 'Informatique',
            subtitle: 'Systèmes & Réseaux',
            imageUrl:
                'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?auto=format&fit=crop&q=80&w=800'),
        Department(
            name: 'Management',
            subtitle: 'Business & Stratégie',
            imageUrl:
                'https://images.unsplash.com/photo-1556761175-5973dc0f32e7?auto=format&fit=crop&q=80&w=800'),
      ],
      programs: [
        Program(
            name: 'Licence Informatique',
            icon: LucideIcons.monitor,
            color: Color(0xFF15AABF),
            badges: [
              {'label': 'Licence', 'icon': LucideIcons.award},
              {'label': '3 ans', 'icon': LucideIcons.clock}
            ]),
        Program(
            name: 'Master Cybersécurité',
            icon: LucideIcons.shieldCheck,
            color: Color(0xFF82C91E),
            badges: [
              {'label': 'Master', 'icon': LucideIcons.award},
              {'label': '2 ans', 'icon': LucideIcons.clock}
            ]),
      ],
      contacts: [
        Contact(
            name: 'Seydou Keita',
            role: 'Service Scolarité',
            phone: '+221 33 824 00 00',
            email: 'scolarite@estm.sn'),
      ],
    ),
    School(
      name: 'UCAO (Université Catholique de l\'Afrique de l\'Ouest)',
      subtitle: 'Université catholique',
      imageUrl:
          'https://images.unsplash.com/photo-1551434678-e076c223a692?q=80&w=800',
      address: 'Bopp, Dakar',
      foundingDate: '2000',
      tuitionFees: '500 000 - 1 200 000 FCFA',
      accreditations: ['CAMES', 'Saint-Siège'],
      departments: [
        Department(
            name: 'Droit',
            subtitle: 'Droit Canonique & Civil',
            imageUrl:
                'https://images.unsplash.com/photo-1589578527966-fdac0f44566c?auto=format&fit=crop&q=80&w=800'),
        Department(
            name: 'Economie',
            subtitle: 'Gestion & Éco',
            imageUrl:
                'https://images.unsplash.com/photo-1554224155-98406858d0be?auto=format&fit=crop&q=80&w=800'),
      ],
      programs: [
        Program(
            name: 'Licence Droit Privé',
            icon: LucideIcons.scale,
            color: Color(0xFFE03131),
            badges: [
              {'label': 'Licence', 'icon': LucideIcons.award},
              {'label': '3 ans', 'icon': LucideIcons.clock}
            ]),
      ],
      contacts: [
        Contact(
            name: 'Sœur Marie',
            role: 'Secrétariat',
            phone: '+221 33 825 00 00',
            email: 'contact@ucao.sn'),
      ],
    ),
    School(
      name: 'Saint Christopher Iba Mar Diop',
      subtitle: 'École privée multidisciplinaire',
      imageUrl:
          'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?q=80&w=800',
      address: 'Dakar, Mermoz',
      foundingDate: '2005',
      tuitionFees: '1 000 000 FCFA / an',
      accreditations: ['CAMES'],
      departments: [
        Department(
            name: 'Médecine',
            subtitle: 'Santé',
            imageUrl:
                'https://images.unsplash.com/photo-1505751172876-fa1923c5c528?auto=format&fit=crop&q=80&w=800'),
      ],
      programs: [
        Program(
            name: 'Médecine',
            icon: LucideIcons.heartPulse,
            color: Color(0xFFF06595),
            badges: [
              {'label': 'Doctorat', 'icon': LucideIcons.award},
              {'label': '7 ans', 'icon': LucideIcons.clock}
            ]),
      ],
      contacts: [
        Contact(
            name: 'Dr. Fall',
            role: 'Directeur des Études',
            phone: '+221 33 860 00 00',
            email: 'etudes@scimd.sn'),
      ],
    ),
    School(
      name: 'ISM (Institut Supérieur de Management)',
      subtitle: 'École de management et commerce',
      imageUrl:
          'https://images.unsplash.com/photo-1519452635265-7b1fbfd1e4e0?q=80&w=800',
      address: 'Dakar, Yoff',
      foundingDate: '1992',
      tuitionFees: '1 500 000 - 3 000 000 FCFA',
      accreditations: ['CAMES', 'AACSB'],
      departments: [
        Department(
            name: 'Business School',
            subtitle: 'Commerce & Marketing',
            imageUrl:
                'https://images.unsplash.com/photo-1460925895917-afdab827c52f?auto=format&fit=crop&q=80&w=800'),
        Department(
            name: 'Digital Campus',
            subtitle: 'Informatique & Tech',
            imageUrl:
                'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&q=80&w=800'),
      ],
      programs: [
        Program(
            name: 'BBA',
            icon: LucideIcons.briefcase,
            color: Color(0xFF1098AD),
            badges: [
              {'label': 'Bachelor', 'icon': LucideIcons.award},
              {'label': '3 ans', 'icon': LucideIcons.clock}
            ]),
        Program(
            name: 'MBA',
            icon: LucideIcons.trendingUp,
            color: Color(0xFFFD7E14),
            badges: [
              {'label': 'Master', 'icon': LucideIcons.award},
              {'label': '2 ans', 'icon': LucideIcons.clock}
            ]),
      ],
      contacts: [
        Contact(
            name: 'Mme Diop',
            role: 'Admissions',
            phone: '+221 33 869 00 00',
            email: 'admissions@ism.sn'),
      ],
    ),
    School(
      name: 'Université Gaston Berger (UGB)',
      subtitle: 'Excellence en sciences et technologies',
      imageUrl:
          'https://images.unsplash.com/photo-1592280771190-3e2e4d571952?q=80&w=800',
      address: 'Saint-Louis, Sanar',
      foundingDate: '1990',
      tuitionFees: '25 000 - 50 000 FCFA',
      accreditations: ['CAMES', 'ANAQ-SUP'],
      departments: [
        Department(
            name: 'Sciences Appliquées',
            subtitle: 'Informatique & Telecom',
            imageUrl:
                'https://images.unsplash.com/photo-1518770660439-4636190af475?q=80&w=800'),
        Department(
            name: 'Socio-Humanités',
            subtitle: 'Lettres & Langues',
            imageUrl:
                'https://images.unsplash.com/photo-1491841223175-824e2ba7d4bb?q=80&w=800'),
      ],
      programs: [
        Program(
            name: 'Informatique',
            icon: LucideIcons.terminal,
            color: Color(0xFF228BE6),
            badges: [
              {'label': 'Master', 'icon': LucideIcons.award},
              {'label': '5 ans', 'icon': LucideIcons.clock}
            ]),
        Program(
            name: 'Agronomie',
            icon: LucideIcons.leaf,
            color: Color(0xFF40C057),
            badges: [
              {'label': 'Ingénieur', 'icon': LucideIcons.award},
              {'label': '5 ans', 'icon': LucideIcons.clock}
            ]),
      ],
      contacts: [
        Contact(
            name: 'Abdoulaye Sene',
            role: 'Représentant Étudiant',
            phone: '+221 77 567 89 01',
            email: 'abdoulaye.sene@ugb.edu.sn'),
      ],
    ),
    School(
      name: 'IAM (Institut Africain de Management)',
      subtitle: 'Leader en formation de managers',
      imageUrl:
          'https://images.unsplash.com/photo-1507679799987-c73779587ccf?q=80&w=800',
      address: 'Dakar, Mermoz',
      foundingDate: '1996',
      tuitionFees: '1 200 000 - 2 500 000 FCFA',
      accreditations: ['CAMES', 'AACSB'],
      departments: [
        Department(
            name: 'Management',
            subtitle: 'Leadership & RH',
            imageUrl:
                'https://images.unsplash.com/photo-1542744173-8e7e53415bb0?q=80&w=800'),
        Department(
            name: 'Finances',
            subtitle: 'Audit & Gestion',
            imageUrl:
                'https://images.unsplash.com/photo-1454165833202-0a97bc39ebce?q=80&w=800'),
      ],
      programs: [
        Program(
            name: 'Gouvernance et Management',
            icon: LucideIcons.users,
            color: Color(0xFFFAB005),
            badges: [
              {'label': 'Master', 'icon': LucideIcons.award},
              {'label': '2 ans', 'icon': LucideIcons.clock}
            ]),
        Program(
            name: 'Marketing et Communication',
            icon: LucideIcons.megaphone,
            color: Color(0xFFBE4BDB),
            badges: [
              {'label': 'Master', 'icon': LucideIcons.award},
              {'label': '2 ans', 'icon': LucideIcons.clock}
            ]),
      ],
      contacts: [
        Contact(
            name: 'Moussa Sall',
            role: 'Bureau des Admissions',
            phone: '+221 33 869 22 22',
            email: 'admissions@groupeiam.com'),
      ],
    ),
    School(
      name: 'Groupe Sup de Co Dakar',
      subtitle: 'L\'école des décideurs de demain',
      imageUrl:
          'https://images.unsplash.com/photo-1523240795612-9a054b0db644?q=80&w=800',
      address: 'Dakar, Point E',
      foundingDate: '1993',
      tuitionFees: '1 500 000 - 3 500 000 FCFA',
      accreditations: ['CAMES', 'EPAS'],
      departments: [
        Department(
            name: 'Business',
            subtitle: 'Stratégie & Entrepreneuriat',
            imageUrl:
                'https://images.unsplash.com/photo-1521737604893-d14cc237f11d?q=80&w=800'),
        Department(
            name: 'Logistique',
            subtitle: 'Transport & Stockage',
            imageUrl:
                'https://images.unsplash.com/photo-1586528116311-ad8dd3c8310d?q=80&w=800'),
      ],
      programs: [
        Program(
            name: 'Commerce International',
            icon: LucideIcons.globe,
            color: Color(0xFFFD7E14),
            badges: [
              {'label': 'Master', 'icon': LucideIcons.award},
              {'label': '5 ans', 'icon': LucideIcons.clock}
            ]),
        Program(
            name: 'Gestion Commerciale',
            icon: LucideIcons.shoppingCart,
            color: Color(0xFF15AABF),
            badges: [
              {'label': 'Bachelor', 'icon': LucideIcons.award},
              {'label': '3 ans', 'icon': LucideIcons.clock}
            ]),
      ],
      contacts: [
        Contact(
            name: 'Fatou Ndiaye',
            role: 'Conseillère Orientation',
            phone: '+221 33 849 69 19',
            email: 'fatou.ndiaye@supdeco.sn'),
      ],
    ),
    School(
      name: 'BEM Dakar (Bordeaux Management School)',
      subtitle: 'Une école monde au cœur de l\'Afrique',
      imageUrl:
          'https://images.unsplash.com/photo-1517048676732-d65bc937f952?q=80&w=800',
      address: 'Dakar, Sacré-Cœur',
      foundingDate: '2008',
      tuitionFees: '2 000 000 - 4 000 000 FCFA',
      accreditations: ['CAMES', 'EQUIS'],
      departments: [
        Department(
            name: 'Management',
            subtitle: 'Global Leaders',
            imageUrl:
                'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?q=80&w=800'),
        Department(
            name: 'Tech',
            subtitle: 'Digital Transformation',
            imageUrl:
                'https://images.unsplash.com/photo-1498050108023-c5249f4df085?q=80&w=800'),
      ],
      programs: [
        Program(
            name: 'Commerce et Gestion',
            icon: LucideIcons.briefcase,
            color: Color(0xFF495057),
            badges: [
              {'label': 'Master', 'icon': LucideIcons.award},
              {'label': '2 ans', 'icon': LucideIcons.clock}
            ]),
        Program(
            name: 'Finance et Comptabilité',
            icon: LucideIcons.banknote,
            color: Color(0xFF228BE6),
            badges: [
              {'label': 'Audit', 'icon': LucideIcons.award},
              {'label': '5 ans', 'icon': LucideIcons.clock}
            ]),
      ],
      contacts: [
        Contact(
            name: 'Pape Diouf',
            role: 'Relations Étudiantes',
            phone: '+221 33 869 82 81',
            email: 'pape.diouf@bem.sn'),
      ],
    ),
    School(
      name: 'Université de Thiès (UT)',
      subtitle: 'Pôle d\'excellence décentralisé',
      imageUrl:
          'https://images.unsplash.com/photo-1524178232363-1fb2b075b655?q=80&w=800',
      address: 'Thiès, Sénégal',
      foundingDate: '2007',
      tuitionFees: '25 000 - 50 000 FCFA',
      accreditations: ['ANAQ-SUP'],
      departments: [
        Department(
            name: 'Génie Civil & Mines',
            subtitle: 'BTP & Energie',
            imageUrl:
                'https://images.unsplash.com/photo-1504307651254-35680f356dfd?q=80&w=800'),
        Department(
            name: 'Santé',
            subtitle: 'Pratiques Médicales',
            imageUrl:
                'https://images.unsplash.com/photo-1505751172876-fa1923c5c528?auto=format&fit=crop&q=80&w=800'),
      ],
      programs: [
        Program(
            name: 'Génie Civil et BTP',
            icon: LucideIcons.construction,
            color: Color(0xFFF76707),
            badges: [
              {'label': 'Ingénieur', 'icon': LucideIcons.award},
              {'label': '5 ans', 'icon': LucideIcons.clock}
            ]),
        Program(
            name: 'Maintenance Informatique',
            icon: LucideIcons.wrench,
            color: Color(0xFF339AF0),
            badges: [
              {'label': 'Licence', 'icon': LucideIcons.award},
              {'label': '3 ans', 'icon': LucideIcons.clock}
            ]),
      ],
      contacts: [
        Contact(
            name: 'Khady Sy',
            role: 'Administration Centrale',
            phone: '+221 33 951 13 34',
            email: 'scolarite@univ-thies.sn'),
      ],
    ),
    School(
      name: 'Université Assane Seck de Ziguinchor (UASZ)',
      subtitle: 'Le savoir au service du développement régional',
      imageUrl:
          'https://images.unsplash.com/photo-1560518883-ce09059eeffa?q=80&w=800',
      address: 'Ziguinchor, Sénégal',
      foundingDate: '2007',
      tuitionFees: '25 000 - 50 000 FCFA',
      accreditations: ['CAMES', 'ANAQ-SUP'],
      departments: [
        Department(
            name: 'Sciences Sociales',
            subtitle: 'Développement local',
            imageUrl:
                'https://images.unsplash.com/photo-1524178232363-1fb2b075b655?q=80&w=800'),
        Department(
            name: 'Sciences Eco',
            subtitle: 'Gestion & Éco',
            imageUrl:
                'https://images.unsplash.com/photo-1460925895917-afdab827c52f?auto=format&fit=crop&q=80&w=800'),
      ],
      programs: [
        Program(
            name: 'Génie Logiciel',
            icon: LucideIcons.cpu,
            color: Color(0xFF228BE6),
            badges: [
              {'label': 'Licence', 'icon': LucideIcons.award},
              {'label': '3 ans', 'icon': LucideIcons.clock}
            ]),
        Program(
            name: 'Droit',
            icon: LucideIcons.scale,
            color: Color(0xFFE03131),
            badges: [
              {'label': 'Licence', 'icon': LucideIcons.award},
              {'label': '3 ans', 'icon': LucideIcons.clock}
            ]),
      ],
      contacts: [
        Contact(
            name: 'Babacar Faye',
            role: 'Conseiller Pédagogique',
            phone: '+221 33 991 68 09',
            email: 'babacar.faye@univ-zig.sn'),
      ],
    ),
  ];
}
