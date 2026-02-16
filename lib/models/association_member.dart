class AssociationMember {
  final int? id;
  final String name;
  final String role;
  final String? phone;
  final String? email;

  const AssociationMember({
    this.id,
    required this.name,
    required this.role,
    this.phone,
    this.email,
  });

  factory AssociationMember.fromJson(Map<String, dynamic> json) {
    return AssociationMember(
      id: json['id'] as int?,
      name: json['name'] as String,
      role: json['role'] as String,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'role': role,
        'phone': phone,
        'email': email,
      };
}
