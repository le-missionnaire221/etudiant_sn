class EmergencyNumber {
  final int? id;
  final String name;
  final String number;
  final String description;

  const EmergencyNumber({
    this.id,
    required this.name,
    required this.number,
    required this.description,
  });

  /// Factory constructor for JSON deserialization (backend integration).
  factory EmergencyNumber.fromJson(Map<String, dynamic> json) {
    return EmergencyNumber(
      id: json['id'] as int?,
      name: json['name'] as String,
      number: json['number'] as String,
      description: json['description'] as String,
    );
  }

  /// Serialize to JSON (for sending data to backend).
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'number': number,
        'description': description,
      };
}
