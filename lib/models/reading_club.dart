import 'package:flutter/material.dart';

class ReadingClub {
  final int? id;
  final String title;
  final String organizer;
  final int memberCount;
  final bool isOrganizer;
  final Session? nextSession;
  final List<Participant>? participants;

  const ReadingClub({
    this.id,
    required this.title,
    required this.organizer,
    required this.memberCount,
    required this.isOrganizer,
    this.nextSession,
    this.participants,
  });

  factory ReadingClub.fromJson(Map<String, dynamic> json) {
    return ReadingClub(
      id: json['id'] as int?,
      title: json['title'] as String,
      organizer: json['organizer'] as String,
      memberCount: json['member_count'] as int,
      isOrganizer: json['is_organizer'] as bool,
      nextSession: json['next_session'] != null
          ? Session.fromJson(json['next_session'])
          : null,
      participants: json['participants'] != null
          ? (json['participants'] as List)
              .map((p) => Participant.fromJson(p))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'organizer': organizer,
        'member_count': memberCount,
        'is_organizer': isOrganizer,
        'next_session': nextSession?.toJson(),
        'participants': participants?.map((p) => p.toJson()).toList(),
      };
}

class Participant {
  final int? id;
  final String name;
  final String initials;
  final String? status;
  final Color? statusColor;

  const Participant({
    this.id,
    required this.name,
    required this.initials,
    this.status,
    this.statusColor,
  });

  factory Participant.fromJson(Map<String, dynamic> json) {
    return Participant(
      id: json['id'] as int?,
      name: json['name'] as String,
      initials: json['initials'] as String,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'initials': initials,
        'status': status,
      };
}

class Session {
  final int? id;
  final String date;
  final String topic;

  const Session({
    this.id,
    required this.date,
    required this.topic,
  });

  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(
      id: json['id'] as int?,
      date: json['date'] as String,
      topic: json['topic'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date,
        'topic': topic,
      };
}
