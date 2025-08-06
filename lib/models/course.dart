import 'package:flutter/material.dart';

class CourseModule {
  final String title;
  final String duration;
  final int lessons;

  CourseModule({
    required this.title,
    required this.duration,
    required this.lessons,
  });
}

class Course {
  final int id;
  final String title;
  final String code;
  final String term;
  final String status;
  final bool isFavorite;
  final Color backgroundColor;
  final Color color;
  final String backgroundImage;
  final bool hasAudio;
  final bool hasNotes;
  final bool hasSettings;
  final int duration;
  final List<CourseModule> modules;

  Course({
    required this.id,
    required this.title,
    required this.code,
    required this.term,
    required this.status,
    required this.isFavorite,
    required this.backgroundColor,
    required this.color,
    required this.backgroundImage,
    required this.hasAudio,
    required this.hasNotes,
    required this.hasSettings,
    required this.duration,
    required this.modules,
  });

  Course copyWith({
    int? id,
    String? title,
    String? code,
    String? term,
    String? status,
    bool? isFavorite,
    Color? backgroundColor,
    Color? color,
    String? backgroundImage,
    bool? hasAudio,
    bool? hasNotes,
    bool? hasSettings,
    int? duration,
    List<CourseModule>? modules,
  }) =>
      Course(
        id: id ?? this.id,
        title: title ?? this.title,
        code: code ?? this.code,
        term: term ?? this.term,
        status: status ?? this.status,
        isFavorite: isFavorite ?? this.isFavorite,
        backgroundColor: backgroundColor ?? this.backgroundColor,
        color: color ?? this.color,
        backgroundImage: backgroundImage ?? this.backgroundImage,
        hasAudio: hasAudio ?? this.hasAudio,
        hasNotes: hasNotes ?? this.hasNotes,
        hasSettings: hasSettings ?? this.hasSettings,
        duration: duration ?? this.duration,
        modules: modules ?? this.modules,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'code': code,
        'term': term,
        'status': status,
        'isFavorite': isFavorite ? 1 : 0,
        'backgroundColor': backgroundColor.value,
        'color': color.value,
        'backgroundImage': backgroundImage,
        'hasAudio': hasAudio ? 1 : 0,
        'hasNotes': hasNotes ? 1 : 0,
        'hasSettings': hasSettings ? 1 : 0,
        'duration': duration,
        'modules': modules
            .map((module) => {
                  'title': module.title,
                  'duration': module.duration,
                  'lessons': module.lessons,
                })
            .toList(),
      };

  factory Course.fromMap(Map<String, dynamic> map) => Course(
        id: map['id'],
        title: map['title'],
        code: map['code'],
        term: map['term'],
        status: map['status'],
        isFavorite: map['isFavorite'] == 1,
        backgroundColor: Color(map['backgroundColor']),
        color: Color(map['color']),
        backgroundImage: map['backgroundImage'],
        hasAudio: map['hasAudio'] == 1,
        hasNotes: map['hasNotes'] == 1,
        hasSettings: map['hasSettings'] == 1,
        duration: map['duration'] ?? 12,
        modules: (map['modules'] as List<dynamic>? ?? [])
            .map((module) => CourseModule(
                  title: module['title'],
                  duration: module['duration'],
                  lessons: module['lessons'],
                ))
            .toList(),
      );
}
