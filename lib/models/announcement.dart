import 'package:flutter/material.dart';

class Announcement {
  final int id;
  final String title;
  final String message;
  final IconData icon;
  final Color color;
  final DateTime createdAt;
  final bool isRead;

  Announcement({
    required this.id,
    required this.title,
    required this.message,
    required this.icon,
    required this.color,
    required this.createdAt,
    this.isRead = false,
  });

  Announcement copyWith({
    int? id,
    String? title,
    String? message,
    IconData? icon,
    Color? color,
    DateTime? createdAt,
    bool? isRead,
  }) =>
      Announcement(
        id: id ?? this.id,
        title: title ?? this.title,
        message: message ?? this.message,
        icon: icon ?? this.icon,
        color: color ?? this.color,
        createdAt: createdAt ?? this.createdAt,
        isRead: isRead ?? this.isRead,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'message': message,
        'iconCodePoint': icon.codePoint,
        'iconFontFamily': icon.fontFamily,
        'colorValue': color.value,
        'createdAt': createdAt.millisecondsSinceEpoch,
        'isRead': isRead ? 1 : 0,
      };

  factory Announcement.fromMap(Map<String, dynamic> map) => Announcement(
        id: map['id'],
        title: map['title'],
        message: map['message'],
        icon: IconData(
          map['iconCodePoint'],
          fontFamily: map['iconFontFamily'],
        ),
        color: Color(map['colorValue']),
        createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
        isRead: map['isRead'] == 1,
      );
}
