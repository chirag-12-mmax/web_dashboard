import 'package:flutter/material.dart';

class Course {
  final int id;
  final String title;
  final String code;
  final String term;
  final String status;
  final bool isFavorite;
  final Color backgroundColor;
  final String backgroundImage;
  final bool hasAudio;
  final bool hasNotes;
  final bool hasSettings;

  Course({
    required this.id,
    required this.title,
    required this.code,
    required this.term,
    required this.status,
    required this.isFavorite,
    required this.backgroundColor,
    required this.backgroundImage,
    required this.hasAudio,
    required this.hasNotes,
    required this.hasSettings,
  });

  Course copyWith({
    int? id,
    String? title,
    String? code,
    String? term,
    String? status,
    bool? isFavorite,
    Color? backgroundColor,
    String? backgroundImage,
    bool? hasAudio,
    bool? hasNotes,
    bool? hasSettings,
  }) => Course(
      id: id ?? this.id,
      title: title ?? this.title,
      code: code ?? this.code,
      term: term ?? this.term,
      status: status ?? this.status,
      isFavorite: isFavorite ?? this.isFavorite,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      backgroundImage: backgroundImage ?? this.backgroundImage,
      hasAudio: hasAudio ?? this.hasAudio,
      hasNotes: hasNotes ?? this.hasNotes,
      hasSettings: hasSettings ?? this.hasSettings,
    );

  Map<String, dynamic> toMap() => {
      'id': id,
      'title': title,
      'code': code,
      'term': term,
      'status': status,
      'isFavorite': isFavorite ? 1 : 0,
      'backgroundColor': backgroundColor.value,
      'backgroundImage': backgroundImage,
      'hasAudio': hasAudio ? 1 : 0,
      'hasNotes': hasNotes ? 1 : 0,
      'hasSettings': hasSettings ? 1 : 0,
    };

  factory Course.fromMap(Map<String, dynamic> map) => Course(
      id: map['id'],
      title: map['title'],
      code: map['code'],
      term: map['term'],
      status: map['status'],
      isFavorite: map['isFavorite'] == 1,
      backgroundColor: Color(map['backgroundColor']),
      backgroundImage: map['backgroundImage'],
      hasAudio: map['hasAudio'] == 1,
      hasNotes: map['hasNotes'] == 1,
      hasSettings: map['hasSettings'] == 1,
    );
}
