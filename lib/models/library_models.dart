import 'package:flutter/material.dart';

class DocumentCategory {
  final int? id;
  final String name;
  final IconData icon;
  final List<LibraryDocument> documents;

  const DocumentCategory({
    this.id,
    required this.name,
    required this.icon,
    required this.documents,
  });
}

class LibraryDocument {
  final int? id;
  final String title;
  final String type;
  final String sizeValue;
  final String sizeUnit;
  final String downloads;

  const LibraryDocument({
    this.id,
    required this.title,
    required this.type,
    required this.sizeValue,
    required this.sizeUnit,
    required this.downloads,
  });

  factory LibraryDocument.fromJson(Map<String, dynamic> json) {
    return LibraryDocument(
      id: json['id'] as int?,
      title: json['title'] as String,
      type: json['type'] as String,
      sizeValue: json['size_value'] as String,
      sizeUnit: json['size_unit'] as String,
      downloads: json['downloads'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'type': type,
        'size_value': sizeValue,
        'size_unit': sizeUnit,
        'downloads': downloads,
      };
}

class Novel {
  final int? id;
  final String title;
  final String author;
  final String downloads;
  final String category;

  const Novel({
    this.id,
    required this.title,
    required this.author,
    required this.downloads,
    required this.category,
  });

  factory Novel.fromJson(Map<String, dynamic> json) {
    return Novel(
      id: json['id'] as int?,
      title: json['title'] as String,
      author: json['author'] as String,
      downloads: json['downloads'] as String,
      category: json['category'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'author': author,
        'downloads': downloads,
        'category': category,
      };
}

class PhysicalLibrary {
  final int? id;
  final String name;
  final String region;
  final String description;
  final String address;
  final String priceRange;
  final List<String> nearbySchools;
  final String hours;
  final String phone;
  final String email;
  final List<String> services;

  const PhysicalLibrary({
    this.id,
    required this.name,
    required this.region,
    required this.description,
    required this.address,
    required this.priceRange,
    required this.nearbySchools,
    required this.hours,
    required this.phone,
    required this.email,
    required this.services,
  });

  factory PhysicalLibrary.fromJson(Map<String, dynamic> json) {
    return PhysicalLibrary(
      id: json['id'] as int?,
      name: json['name'] as String,
      region: json['region'] as String,
      description: json['description'] as String,
      address: json['address'] as String,
      priceRange: json['price_range'] as String,
      nearbySchools: List<String>.from(json['nearby_schools'] ?? []),
      hours: json['hours'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      services: List<String>.from(json['services'] ?? []),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'region': region,
        'description': description,
        'address': address,
        'price_range': priceRange,
        'nearby_schools': nearbySchools,
        'hours': hours,
        'phone': phone,
        'email': email,
        'services': services,
      };
}
