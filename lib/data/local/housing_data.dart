import '../../models/models.dart';

class HousingData {
  HousingData._();

  static final List<HousingListing> listings = [
    HousingListing(
      title: 'Chambre meublée proche UCAD',
      location: 'Fann Résidence, Dakar',
      type: 'Chambre',
      price: '150 000 FCFA / mois',
      bedroomCount: 1,
      bathroomCount: 1,
      agency: 'ImmoSénégal',
      amenities: ['Wi-Fi', 'Climatisation', 'Gardiennage'],
      nearbySchools: ['UCAD', 'ESP', 'ISI'],
      phone: '+221 77 123 45 67',
    ),
    HousingListing(
      title: 'Studio moderne à Keur Gorgui',
      location: 'Cité Keur Gorgui, Dakar',
      type: 'Studio',
      price: '250 000 FCFA / mois',
      bedroomCount: 1,
      bathroomCount: 1,
      agency: 'Dakar Immo',
      amenities: ['Balcon', 'Cuisine équipée', 'Parking', 'Sécurité 24/7'],
      nearbySchools: ['ISM', 'IAM', 'CESTI'],
      phone: '+221 76 234 56 78',
    ),
    HousingListing(
      title: 'Appartement F3 spacieux',
      location: 'Liberté 6, Dakar',
      type: 'Appartement',
      price: '350 000 FCFA / mois',
      bedroomCount: 2,
      bathroomCount: 2,
      agency: 'Immo Express',
      amenities: ['Terrasse', 'Proche commerces', 'Réservoir d\'eau'],
      nearbySchools: ['ESTM', 'Groupe Sup de Co'],
      phone: '+221 70 345 67 89',
    ),
    HousingListing(
      title: 'Chambre chez l\'habitant',
      location: 'Ouakam, Dakar',
      type: 'Chambre',
      price: '80 000 FCFA / mois',
      bedroomCount: 1,
      bathroomCount: 1,
      agency: 'Particulier',
      amenities: ['Meublé', 'Cuisine partagée', 'Électricité incluse'],
      nearbySchools: ['UCAD', 'ESMT'],
      phone: '+221 77 456 78 90',
    ),
    HousingListing(
      title: 'Studio étudiant à Sanit Lambert',
      location: 'Mermoz, Dakar',
      type: 'Studio',
      price: '120 000 FCFA / mois',
      bedroomCount: 1,
      bathroomCount: 1,
      agency: 'Particulier',
      amenities: ['Wi-Fi gratuit', 'Rez-de-chaussée', 'Zone calme'],
      nearbySchools: ['ISM', 'IAM'],
      phone: '+221 78 567 89 01',
    ),
  ];
}
