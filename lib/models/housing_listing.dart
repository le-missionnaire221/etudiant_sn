class HousingListing {
  final int? id;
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

  const HousingListing({
    this.id,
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

  factory HousingListing.fromJson(Map<String, dynamic> json) {
    return HousingListing(
      id: json['id'] as int?,
      title: json['title'] as String,
      location: json['location'] as String,
      type: json['type'] as String,
      price: json['price'] as String,
      bedroomCount: json['bedroom_count'] as int,
      bathroomCount: json['bathroom_count'] as int,
      agency: json['agency'] as String,
      amenities: List<String>.from(json['amenities'] ?? []),
      nearbySchools: List<String>.from(json['nearby_schools'] ?? []),
      phone: json['phone'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'location': location,
        'type': type,
        'price': price,
        'bedroom_count': bedroomCount,
        'bathroom_count': bathroomCount,
        'agency': agency,
        'amenities': amenities,
        'nearby_schools': nearbySchools,
        'phone': phone,
      };
}
