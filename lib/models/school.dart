import 'package:flutter/material.dart';

class Contact {
  final int? id;
  final String name;
  final String role;
  final String phone;
  final String email;

  const Contact({
    this.id,
    required this.name,
    required this.role,
    required this.phone,
    required this.email,
  });

  factory Contact.fromJson(Map<String, dynamic> json) {
    return Contact(
      id: json['id'] as int?,
      name: json['name'] as String,
      role: json['role'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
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

class Program {
  final int? id;
  final String name;
  final IconData icon;
  final Color color;
  final List<Map<String, dynamic>> badges;

  const Program({
    this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.badges,
  });
}

class Department {
  final int? id;
  final String name;
  final String subtitle;
  final String imageUrl;

  const Department({
    this.id,
    required this.name,
    required this.subtitle,
    required this.imageUrl,
  });

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      id: json['id'] as int?,
      name: json['name'] as String,
      subtitle: json['subtitle'] as String,
      imageUrl: json['image_url'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'subtitle': subtitle,
        'image_url': imageUrl,
      };
}

class School {
  final int? id;
  final String name;
  final String subtitle;
  final String imageUrl;
  final String address;
  final String foundingDate;
  final String tuitionFees;
  final List<String> accreditations;
  final List<Department> departments;
  final List<Program> programs;
  final List<Contact> contacts;

  const School({
    this.id,
    required this.name,
    required this.subtitle,
    required this.imageUrl,
    required this.address,
    required this.foundingDate,
    required this.tuitionFees,
    required this.accreditations,
    required this.departments,
    required this.programs,
    required this.contacts,
  });
}
