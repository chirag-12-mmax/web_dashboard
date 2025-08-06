import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:flutter/material.dart';
import '../models/course.dart';
import '../models/user.dart';
import '../models/todo_item.dart';
import '../models/announcement.dart';
import '../utils/app_colors.dart';
import '../utils/app_strings.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    try {
      String path = join(await getDatabasesPath(), 'dashboard.db');
      return await openDatabase(
        path,
        version: 3,
        onCreate: _onCreate,
        onUpgrade: _onUpgrade,
      );
    } catch (e) {
      // Fallback for web or other platforms
      print('Database initialization error: $e');
      // Return a mock database or handle gracefully
      throw Exception('Database not available on this platform');
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    // Create courses table
    await db.execute('''
      CREATE TABLE courses (
        id INTEGER PRIMARY KEY,
        title TEXT,
        code TEXT,
        term TEXT,
        status TEXT,
        isFavorite INTEGER,
        backgroundColor INTEGER,
        color INTEGER,
        backgroundImage TEXT,
        hasAudio INTEGER,
        hasNotes INTEGER,
        hasSettings INTEGER,
        duration INTEGER,
        modules TEXT
      )
    ''');

    // Create users table
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY,
        name TEXT,
        email TEXT,
        language TEXT,
        profileImage TEXT
      )
    ''');

    // Create todo_items table
    await db.execute('''
      CREATE TABLE todo_items (
        id INTEGER PRIMARY KEY,
        title TEXT,
        isCompleted INTEGER,
        createdAt INTEGER,
        completedAt INTEGER
      )
    ''');

    // Create announcements table
    await db.execute('''
      CREATE TABLE announcements (
        id INTEGER PRIMARY KEY,
        title TEXT,
        message TEXT,
        iconCodePoint INTEGER,
        iconFontFamily TEXT,
        colorValue INTEGER,
        createdAt INTEGER,
        isRead INTEGER
      )
    ''');

    // Insert sample data
    await _insertSampleData(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Create todo_items table
      await db.execute('''
        CREATE TABLE todo_items (
          id INTEGER PRIMARY KEY,
          title TEXT,
          isCompleted INTEGER,
          createdAt INTEGER,
          completedAt INTEGER
        )
      ''');

      // Create announcements table
      await db.execute('''
        CREATE TABLE announcements (
          id INTEGER PRIMARY KEY,
          title TEXT,
          message TEXT,
          iconCodePoint INTEGER,
          iconFontFamily TEXT,
          colorValue INTEGER,
          createdAt INTEGER,
          isRead INTEGER
        )
      ''');

      // Insert sample data for new tables
      await _insertSampleDataForNewTables(db);
    }
  }

  Future<void> _insertSampleDataForNewTables(Database db) async {
    // Sample todo items
    final todoItems = [
      {
        'id': 1,
        'title': AppStrings.completeProjectProposal,
        'isCompleted': 1,
        'createdAt': DateTime.now()
            .subtract(const Duration(days: 2))
            .millisecondsSinceEpoch,
        'completedAt': DateTime.now()
            .subtract(const Duration(days: 1))
            .millisecondsSinceEpoch,
      },
      {
        'id': 2,
        'title': AppStrings.reviewCodeChanges,
        'isCompleted': 0,
        'createdAt': DateTime.now()
            .subtract(const Duration(days: 1))
            .millisecondsSinceEpoch,
        'completedAt': null,
      },
      {
        'id': 3,
        'title': AppStrings.scheduleTeamMeeting,
        'isCompleted': 0,
        'createdAt': DateTime.now().millisecondsSinceEpoch,
        'completedAt': null,
      },
      {
        'id': 4,
        'title': AppStrings.updateDocumentation,
        'isCompleted': 1,
        'createdAt': DateTime.now()
            .subtract(const Duration(days: 3))
            .millisecondsSinceEpoch,
        'completedAt': DateTime.now()
            .subtract(const Duration(hours: 6))
            .millisecondsSinceEpoch,
      },
      {
        'id': 5,
        'title': AppStrings.preparePresentation,
        'isCompleted': 0,
        'createdAt': DateTime.now().millisecondsSinceEpoch,
        'completedAt': null,
      },
    ];

    for (final todo in todoItems) {
      await db.insert('todo_items', todo);
    }

    // Sample announcements
    final announcements = [
      {
        'id': 1,
        'title': AppStrings.systemMaintenance,
        'message': AppStrings.scheduledMaintenance,
        'iconCodePoint': 0xe3c9, // Icons.warning
        'iconFontFamily': 'MaterialIcons',
        'colorValue': AppColors.orange.value,
        'createdAt': DateTime.now()
            .subtract(const Duration(hours: 2))
            .millisecondsSinceEpoch,
        'isRead': 0,
      },
      {
        'id': 2,
        'title': AppStrings.newFeature,
        'message': AppStrings.dashboardAnalytics,
        'iconCodePoint': 0xe3c8, // Icons.new_releases
        'iconFontFamily': 'MaterialIcons',
        'colorValue': AppColors.green.value,
        'createdAt': DateTime.now()
            .subtract(const Duration(hours: 4))
            .millisecondsSinceEpoch,
        'isRead': 0,
      },
      {
        'id': 3,
        'title': AppStrings.holidayNotice,
        'message': AppStrings.officeClosed,
        'iconCodePoint': 0xe878, // Icons.event
        'iconFontFamily': 'MaterialIcons',
        'colorValue': AppColors.blue.value,
        'createdAt': DateTime.now()
            .subtract(const Duration(days: 1))
            .millisecondsSinceEpoch,
        'isRead': 1,
      },
      {
        'id': 4,
        'title': AppStrings.securityUpdate,
        'message': AppStrings.updatePassword,
        'iconCodePoint': 0xe32a, // Icons.security
        'iconFontFamily': 'MaterialIcons',
        'colorValue': AppColors.pink.value,
        'createdAt': DateTime.now()
            .subtract(const Duration(days: 2))
            .millisecondsSinceEpoch,
        'isRead': 0,
      },
      {
        'id': 5,
        'title': AppStrings.trainingSession,
        'message': AppStrings.flutterWorkshop,
        'iconCodePoint': 0xe80c, // Icons.school
        'iconFontFamily': 'MaterialIcons',
        'colorValue': AppColors.gold.value,
        'createdAt': DateTime.now()
            .subtract(const Duration(days: 3))
            .millisecondsSinceEpoch,
        'isRead': 0,
      },
    ];

    for (final announcement in announcements) {
      await db.insert('announcements', announcement);
    }
  }

  Future<void> _insertSampleData(Database db) async {
    // Sample courses with modules
    final courses = [
      {
        'id': 1,
        'title': 'Flutter Development',
        'code': 'CS-401',
        'term': 'Fall 2024',
        'status': 'Active',
        'isFavorite': 0,
        'backgroundColor': AppColors.coursePurple.value,
        'color': AppColors.coursePurple.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 12,
        'modules':
            '[{"title":"Introduction to Flutter","duration":"2 hours","lessons":5},{"title":"Widgets & Layout","duration":"4 hours","lessons":8},{"title":"State Management","duration":"6 hours","lessons":12},{"title":"Navigation & Routing","duration":"3 hours","lessons":6},{"title":"API Integration","duration":"5 hours","lessons":10},{"title":"Final Project","duration":"8 hours","lessons":15}]',
      },
      {
        'id': 2,
        'title': 'Web Development',
        'code': 'CS-402',
        'term': 'Fall 2024',
        'status': 'Active',
        'isFavorite': 1,
        'backgroundColor': AppColors.coursePink.value,
        'color': AppColors.coursePink.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 0,
        'hasSettings': 1,
        'duration': 10,
        'modules':
            '[{"title":"HTML & CSS Basics","duration":"3 hours","lessons":6},{"title":"JavaScript Fundamentals","duration":"5 hours","lessons":10},{"title":"React Framework","duration":"8 hours","lessons":15},{"title":"Backend Development","duration":"6 hours","lessons":12},{"title":"Database Design","duration":"4 hours","lessons":8}]',
      },
      {
        'id': 3,
        'title': 'Data Science',
        'code': 'CS-403',
        'term': 'Spring 2024',
        'status': 'Active',
        'isFavorite': 0,
        'backgroundColor': AppColors.courseGreen.value,
        'color': AppColors.courseGreen.value,
        'backgroundImage': '',
        'hasAudio': 0,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 14,
        'modules':
            '[{"title":"Python Basics","duration":"4 hours","lessons":8},{"title":"Data Analysis","duration":"6 hours","lessons":12},{"title":"Machine Learning","duration":"8 hours","lessons":16},{"title":"Data Visualization","duration":"5 hours","lessons":10},{"title":"Statistical Analysis","duration":"7 hours","lessons":14}]',
      },
      {
        'id': 4,
        'title': 'AI & Machine Learning',
        'code': 'CS-404',
        'term': 'Summer 2024',
        'status': 'Active',
        'isFavorite': 1,
        'backgroundColor': AppColors.courseOrange.value,
        'color': AppColors.courseOrange.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 0,
        'duration': 16,
        'modules':
            '[{"title":"AI Fundamentals","duration":"5 hours","lessons":10},{"title":"Neural Networks","duration":"8 hours","lessons":16},{"title":"Deep Learning","duration":"10 hours","lessons":20},{"title":"Natural Language Processing","duration":"7 hours","lessons":14},{"title":"Computer Vision","duration":"6 hours","lessons":12}]',
      },
      {
        'id': 5,
        'title': 'Mobile App Development',
        'code': 'CS-405',
        'term': 'Fall 2024',
        'status': 'Active',
        'isFavorite': 0,
        'backgroundColor': AppColors.courseIndigo.value,
        'color': AppColors.courseIndigo.value,
        'backgroundImage': '',
        'hasAudio': 0,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 12,
        'modules':
            '[{"title":"iOS Development","duration":"6 hours","lessons":12},{"title":"Android Development","duration":"6 hours","lessons":12},{"title":"Cross-platform Apps","duration":"8 hours","lessons":16},{"title":"App Store Deployment","duration":"3 hours","lessons":6},{"title":"Testing & Debugging","duration":"4 hours","lessons":8}]',
      },
      {
        'id': 6,
        'title': 'Cybersecurity',
        'code': 'CS-406',
        'term': 'Spring 2024',
        'status': 'Active',
        'isFavorite': 1,
        'backgroundColor': AppColors.coursePurple.value,
        'color': AppColors.coursePurple.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 10,
        'modules':
            '[{"title":"Security Fundamentals","duration":"4 hours","lessons":8},{"title":"Network Security","duration":"6 hours","lessons":12},{"title":"Cryptography","duration":"5 hours","lessons":10},{"title":"Ethical Hacking","duration":"7 hours","lessons":14},{"title":"Security Auditing","duration":"4 hours","lessons":8}]',
      },
      {
        'id': 7,
        'title': 'Cloud Computing',
        'code': 'CS-407',
        'term': 'Summer 2024',
        'status': 'Active',
        'isFavorite': 0,
        'backgroundColor': AppColors.courseGreen.value,
        'color': AppColors.courseGreen.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 8,
        'modules':
            '[{"title":"Cloud Fundamentals","duration":"3 hours","lessons":6},{"title":"AWS Services","duration":"6 hours","lessons":12},{"title":"Azure Platform","duration":"5 hours","lessons":10},{"title":"Google Cloud","duration":"4 hours","lessons":8},{"title":"DevOps Practices","duration":"6 hours","lessons":12}]',
      },
      {
        'id': 8,
        'title': 'Blockchain Development',
        'code': 'CS-408',
        'term': 'Fall 2024',
        'status': 'Active',
        'isFavorite': 1,
        'backgroundColor': AppColors.coursePink.value,
        'color': AppColors.coursePink.value,
        'backgroundImage': '',
        'hasAudio': 0,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 12,
        'modules':
            '[{"title":"Blockchain Basics","duration":"4 hours","lessons":8},{"title":"Smart Contracts","duration":"6 hours","lessons":12},{"title":"Ethereum Development","duration":"8 hours","lessons":16},{"title":"DeFi Applications","duration":"5 hours","lessons":10},{"title":"NFT Development","duration":"4 hours","lessons":8}]',
      },
      {
        'id': 9,
        'title': 'Game Development',
        'code': 'CS-409',
        'term': 'Spring 2024',
        'status': 'Active',
        'isFavorite': 0,
        'backgroundColor': AppColors.courseOrange.value,
        'color': AppColors.courseOrange.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 14,
        'modules':
            '[{"title":"Game Design Principles","duration":"5 hours","lessons":10},{"title":"Unity Engine","duration":"8 hours","lessons":16},{"title":"3D Modeling","duration":"6 hours","lessons":12},{"title":"Game Physics","duration":"5 hours","lessons":10},{"title":"Multiplayer Games","duration":"7 hours","lessons":14}]',
      },
      {
        'id': 10,
        'title': 'UI/UX Design',
        'code': 'CS-410',
        'term': 'Summer 2024',
        'status': 'Active',
        'isFavorite': 1,
        'backgroundColor': AppColors.courseIndigo.value,
        'color': AppColors.courseIndigo.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 10,
        'modules':
            '[{"title":"Design Principles","duration":"4 hours","lessons":8},{"title":"User Research","duration":"5 hours","lessons":10},{"title":"Wireframing","duration":"6 hours","lessons":12},{"title":"Prototyping","duration":"7 hours","lessons":14},{"title":"User Testing","duration":"4 hours","lessons":8}]',
      },
      {
        'id': 11,
        'title': 'DevOps Engineering',
        'code': 'CS-411',
        'term': 'Fall 2024',
        'status': 'Active',
        'isFavorite': 0,
        'backgroundColor': AppColors.coursePurple.value,
        'color': AppColors.coursePurple.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 12,
        'modules':
            '[{"title":"CI/CD Pipelines","duration":"5 hours","lessons":10},{"title":"Docker & Containers","duration":"6 hours","lessons":12},{"title":"Kubernetes Orchestration","duration":"8 hours","lessons":16},{"title":"Infrastructure as Code","duration":"7 hours","lessons":14},{"title":"Monitoring & Logging","duration":"5 hours","lessons":10}]',
      },
      {
        'id': 12,
        'title': 'Full Stack Development',
        'code': 'CS-412',
        'term': 'Spring 2024',
        'status': 'Active',
        'isFavorite': 1,
        'backgroundColor': AppColors.coursePink.value,
        'color': AppColors.coursePink.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 14,
        'modules':
            '[{"title":"Frontend Development","duration":"6 hours","lessons":12},{"title":"Backend APIs","duration":"8 hours","lessons":16},{"title":"Database Design","duration":"5 hours","lessons":10},{"title":"Authentication & Security","duration":"6 hours","lessons":12},{"title":"Deployment Strategies","duration":"4 hours","lessons":8}]',
      },
      {
        'id': 13,
        'title': 'Data Engineering',
        'code': 'CS-413',
        'term': 'Summer 2024',
        'status': 'Active',
        'isFavorite': 0,
        'backgroundColor': AppColors.courseGreen.value,
        'color': AppColors.courseGreen.value,
        'backgroundImage': '',
        'hasAudio': 0,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 16,
        'modules':
            '[{"title":"Data Pipeline Design","duration":"7 hours","lessons":14},{"title":"ETL Processes","duration":"8 hours","lessons":16},{"title":"Data Warehousing","duration":"6 hours","lessons":12},{"title":"Stream Processing","duration":"5 hours","lessons":10},{"title":"Data Quality & Governance","duration":"4 hours","lessons":8}]',
      },
      {
        'id': 14,
        'title': 'Software Architecture',
        'code': 'CS-414',
        'term': 'Fall 2024',
        'status': 'Active',
        'isFavorite': 1,
        'backgroundColor': AppColors.courseOrange.value,
        'color': AppColors.courseOrange.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 12,
        'modules':
            '[{"title":"Architecture Patterns","duration":"6 hours","lessons":12},{"title":"Microservices Design","duration":"8 hours","lessons":16},{"title":"System Design","duration":"7 hours","lessons":14},{"title":"Performance Optimization","duration":"5 hours","lessons":10},{"title":"Scalability Strategies","duration":"6 hours","lessons":12}]',
      },
      {
        'id': 15,
        'title': 'Mobile Game Development',
        'code': 'CS-415',
        'term': 'Spring 2024',
        'status': 'Active',
        'isFavorite': 0,
        'backgroundColor': AppColors.courseIndigo.value,
        'color': AppColors.courseIndigo.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 14,
        'modules':
            '[{"title":"Game Mechanics","duration":"5 hours","lessons":10},{"title":"Mobile Optimization","duration":"6 hours","lessons":12},{"title":"Monetization Strategies","duration":"4 hours","lessons":8},{"title":"User Engagement","duration":"7 hours","lessons":14},{"title":"App Store Optimization","duration":"3 hours","lessons":6}]',
      },
      {
        'id': 16,
        'title': 'Machine Learning Operations',
        'code': 'CS-416',
        'term': 'Summer 2024',
        'status': 'Active',
        'isFavorite': 1,
        'backgroundColor': AppColors.coursePurple.value,
        'color': AppColors.coursePurple.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 12,
        'modules':
            '[{"title":"ML Model Deployment","duration":"6 hours","lessons":12},{"title":"Model Monitoring","duration":"5 hours","lessons":10},{"title":"A/B Testing","duration":"4 hours","lessons":8},{"title":"Model Versioning","duration":"3 hours","lessons":6},{"title":"Production ML Systems","duration":"8 hours","lessons":16}]',
      },
      {
        'id': 17,
        'title': 'Web3 Development',
        'code': 'CS-417',
        'term': 'Fall 2024',
        'status': 'Active',
        'isFavorite': 0,
        'backgroundColor': AppColors.coursePink.value,
        'color': AppColors.coursePink.value,
        'backgroundImage': '',
        'hasAudio': 0,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 16,
        'modules':
            '[{"title":"Web3 Fundamentals","duration":"5 hours","lessons":10},{"title":"DApp Development","duration":"8 hours","lessons":16},{"title":"Smart Contract Security","duration":"6 hours","lessons":12},{"title":"Token Economics","duration":"4 hours","lessons":8},{"title":"DeFi Protocols","duration":"7 hours","lessons":14}]',
      },
      {
        'id': 18,
        'title': 'Cloud Native Applications',
        'code': 'CS-418',
        'term': 'Spring 2024',
        'status': 'Active',
        'isFavorite': 1,
        'backgroundColor': AppColors.courseGreen.value,
        'color': AppColors.courseGreen.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 10,
        'modules':
            '[{"title":"Cloud Architecture","duration":"4 hours","lessons":8},{"title":"Serverless Computing","duration":"6 hours","lessons":12},{"title":"Microservices","duration":"8 hours","lessons":16},{"title":"API Gateway Design","duration":"5 hours","lessons":10},{"title":"Cloud Security","duration":"4 hours","lessons":8}]',
      },
      {
        'id': 19,
        'title': 'Augmented Reality Development',
        'code': 'CS-419',
        'term': 'Summer 2024',
        'status': 'Active',
        'isFavorite': 0,
        'backgroundColor': AppColors.courseOrange.value,
        'color': AppColors.courseOrange.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 14,
        'modules':
            '[{"title":"AR Fundamentals","duration":"5 hours","lessons":10},{"title":"ARKit Development","duration":"7 hours","lessons":14},{"title":"ARCore Development","duration":"6 hours","lessons":12},{"title":"3D Modeling for AR","duration":"5 hours","lessons":10},{"title":"AR User Experience","duration":"4 hours","lessons":8}]',
      },
      {
        'id': 20,
        'title': 'Internet of Things',
        'code': 'CS-420',
        'term': 'Fall 2024',
        'status': 'Active',
        'isFavorite': 1,
        'backgroundColor': AppColors.courseIndigo.value,
        'color': AppColors.courseIndigo.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 12,
        'modules':
            '[{"title":"IoT Architecture","duration":"4 hours","lessons":8},{"title":"Sensor Networks","duration":"6 hours","lessons":12},{"title":"Edge Computing","duration":"5 hours","lessons":10},{"title":"IoT Security","duration":"7 hours","lessons":14},{"title":"Data Analytics for IoT","duration":"6 hours","lessons":12}]',
      },
      {
        'id': 21,
        'title': 'Natural Language Processing',
        'code': 'CS-421',
        'term': 'Spring 2024',
        'status': 'Active',
        'isFavorite': 0,
        'backgroundColor': AppColors.coursePurple.value,
        'color': AppColors.coursePurple.value,
        'backgroundImage': '',
        'hasAudio': 0,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 16,
        'modules':
            '[{"title":"NLP Fundamentals","duration":"6 hours","lessons":12},{"title":"Text Processing","duration":"7 hours","lessons":14},{"title":"Language Models","duration":"8 hours","lessons":16},{"title":"Sentiment Analysis","duration":"5 hours","lessons":10},{"title":"Chatbot Development","duration":"6 hours","lessons":12}]',
      },
      {
        'id': 22,
        'title': 'Computer Vision',
        'code': 'CS-422',
        'term': 'Summer 2024',
        'status': 'Active',
        'isFavorite': 1,
        'backgroundColor': AppColors.coursePink.value,
        'color': AppColors.coursePink.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 14,
        'modules':
            '[{"title":"Image Processing","duration":"5 hours","lessons":10},{"title":"Object Detection","duration":"7 hours","lessons":14},{"title":"Face Recognition","duration":"6 hours","lessons":12},{"title":"Video Analysis","duration":"8 hours","lessons":16},{"title":"Real-time Vision","duration":"5 hours","lessons":10}]',
      },
      {
        'id': 23,
        'title': 'Quantum Computing',
        'code': 'CS-423',
        'term': 'Fall 2024',
        'status': 'Active',
        'isFavorite': 0,
        'backgroundColor': AppColors.courseGreen.value,
        'color': AppColors.courseGreen.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 18,
        'modules':
            '[{"title":"Quantum Mechanics","duration":"8 hours","lessons":16},{"title":"Quantum Algorithms","duration":"10 hours","lessons":20},{"title":"Quantum Programming","duration":"6 hours","lessons":12},{"title":"Quantum Cryptography","duration":"5 hours","lessons":10},{"title":"Quantum Machine Learning","duration":"7 hours","lessons":14}]',
      },
      {
        'id': 24,
        'title': 'Robotics Programming',
        'code': 'CS-424',
        'term': 'Spring 2024',
        'status': 'Active',
        'isFavorite': 1,
        'backgroundColor': AppColors.courseOrange.value,
        'color': AppColors.courseOrange.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 16,
        'modules':
            '[{"title":"Robot Kinematics","duration":"6 hours","lessons":12},{"title":"Path Planning","duration":"7 hours","lessons":14},{"title":"Computer Vision for Robots","duration":"8 hours","lessons":16},{"title":"Robot Learning","duration":"5 hours","lessons":10},{"title":"Human-Robot Interaction","duration":"4 hours","lessons":8}]',
      },
      {
        'id': 25,
        'title': 'Digital Marketing Analytics',
        'code': 'CS-425',
        'term': 'Summer 2024',
        'status': 'Active',
        'isFavorite': 0,
        'backgroundColor': AppColors.courseIndigo.value,
        'color': AppColors.courseIndigo.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
        'duration': 10,
        'modules':
            '[{"title":"Marketing Analytics","duration":"4 hours","lessons":8},{"title":"SEO & SEM","duration":"6 hours","lessons":12},{"title":"Social Media Analytics","duration":"5 hours","lessons":10},{"title":"Conversion Optimization","duration":"4 hours","lessons":8},{"title":"Marketing Automation","duration":"3 hours","lessons":6}]',
      },
    ];

    for (final course in courses) {
      await db.insert('courses', course);
    }

    // Sample user
    await db.insert('users', {
      'id': 1,
      'name': 'John Doe',
      'email': 'john.doe@nyu.edu',
      'language': AppStrings.english,
      'profileImage': '',
    });

    // Sample todo items
    final todoItems = [
      {
        'id': 1,
        'title': AppStrings.completeProjectProposal,
        'isCompleted': 1,
        'createdAt': DateTime.now()
            .subtract(const Duration(days: 2))
            .millisecondsSinceEpoch,
        'completedAt': DateTime.now()
            .subtract(const Duration(days: 1))
            .millisecondsSinceEpoch,
      },
      {
        'id': 2,
        'title': AppStrings.reviewCodeChanges,
        'isCompleted': 0,
        'createdAt': DateTime.now()
            .subtract(const Duration(days: 1))
            .millisecondsSinceEpoch,
        'completedAt': null,
      },
      {
        'id': 3,
        'title': AppStrings.scheduleTeamMeeting,
        'isCompleted': 0,
        'createdAt': DateTime.now().millisecondsSinceEpoch,
        'completedAt': null,
      },
      {
        'id': 4,
        'title': AppStrings.updateDocumentation,
        'isCompleted': 1,
        'createdAt': DateTime.now()
            .subtract(const Duration(days: 3))
            .millisecondsSinceEpoch,
        'completedAt': DateTime.now()
            .subtract(const Duration(hours: 6))
            .millisecondsSinceEpoch,
      },
      {
        'id': 5,
        'title': AppStrings.preparePresentation,
        'isCompleted': 0,
        'createdAt': DateTime.now().millisecondsSinceEpoch,
        'completedAt': null,
      },
    ];

    for (final todo in todoItems) {
      await db.insert('todo_items', todo);
    }

    // Sample announcements
    final announcements = [
      {
        'id': 1,
        'title': AppStrings.systemMaintenance,
        'message': AppStrings.scheduledMaintenance,
        'iconCodePoint': 0xe3c9, // Icons.warning
        'iconFontFamily': 'MaterialIcons',
        'colorValue': AppColors.orange.value,
        'createdAt': DateTime.now()
            .subtract(const Duration(hours: 2))
            .millisecondsSinceEpoch,
        'isRead': 0,
      },
      {
        'id': 2,
        'title': AppStrings.newFeature,
        'message': AppStrings.dashboardAnalytics,
        'iconCodePoint': 0xe3c8, // Icons.new_releases
        'iconFontFamily': 'MaterialIcons',
        'colorValue': AppColors.green.value,
        'createdAt': DateTime.now()
            .subtract(const Duration(hours: 4))
            .millisecondsSinceEpoch,
        'isRead': 0,
      },
      {
        'id': 3,
        'title': AppStrings.holidayNotice,
        'message': AppStrings.officeClosed,
        'iconCodePoint': 0xe878, // Icons.event
        'iconFontFamily': 'MaterialIcons',
        'colorValue': AppColors.blue.value,
        'createdAt': DateTime.now()
            .subtract(const Duration(days: 1))
            .millisecondsSinceEpoch,
        'isRead': 1,
      },
      {
        'id': 4,
        'title': AppStrings.securityUpdate,
        'message': AppStrings.updatePassword,
        'iconCodePoint': 0xe32a, // Icons.security
        'iconFontFamily': 'MaterialIcons',
        'colorValue': AppColors.pink.value,
        'createdAt': DateTime.now()
            .subtract(const Duration(days: 2))
            .millisecondsSinceEpoch,
        'isRead': 0,
      },
      {
        'id': 5,
        'title': AppStrings.trainingSession,
        'message': AppStrings.flutterWorkshop,
        'iconCodePoint': 0xe80c, // Icons.school
        'iconFontFamily': 'MaterialIcons',
        'colorValue': AppColors.gold.value,
        'createdAt': DateTime.now()
            .subtract(const Duration(days: 3))
            .millisecondsSinceEpoch,
        'isRead': 0,
      },
    ];

    for (final announcement in announcements) {
      await db.insert('announcements', announcement);
    }
  }

  Future<List<Course>> getCourses() async {
    try {
      final db = await database;
      final List<Map<String, dynamic>> maps = await db.query('courses');
      return List.generate(maps.length, (i) => Course.fromMap(maps[i]));
    } catch (e) {
      print('Error loading courses: $e');
      // Return mock data if database fails
      return _getMockCourses();
    }
  }

  List<Course> _getMockCourses() => [
        Course(
          id: 1,
          title: 'Flutter Development',
          code: 'CS-401',
          term: 'Fall 2024',
          status: 'Active',
          isFavorite: false,
          backgroundColor: AppColors.coursePurple,
          color: AppColors.coursePurple,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 12,
          modules: [
            CourseModule(
                title: 'Introduction to Flutter',
                duration: '2 hours',
                lessons: 5),
            CourseModule(
                title: 'Widgets & Layout', duration: '4 hours', lessons: 8),
            CourseModule(
                title: 'State Management', duration: '6 hours', lessons: 12),
          ],
        ),
        Course(
          id: 2,
          title: 'Web Development',
          code: 'CS-402',
          term: 'Fall 2024',
          status: 'Active',
          isFavorite: true,
          backgroundColor: AppColors.coursePink,
          color: AppColors.coursePink,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: false,
          hasSettings: true,
          duration: 10,
          modules: [
            CourseModule(
                title: 'HTML & CSS Basics', duration: '3 hours', lessons: 6),
            CourseModule(
                title: 'JavaScript Fundamentals',
                duration: '5 hours',
                lessons: 10),
            CourseModule(
                title: 'React Framework', duration: '8 hours', lessons: 15),
          ],
        ),
        Course(
          id: 3,
          title: 'Data Science',
          code: 'CS-403',
          term: 'Spring 2024',
          status: 'Active',
          isFavorite: false,
          backgroundColor: AppColors.courseGreen,
          color: AppColors.courseGreen,
          backgroundImage: '',
          hasAudio: false,
          hasNotes: true,
          hasSettings: true,
          duration: 14,
          modules: [
            CourseModule(
                title: 'Python Basics', duration: '4 hours', lessons: 8),
            CourseModule(
                title: 'Data Analysis', duration: '6 hours', lessons: 12),
            CourseModule(
                title: 'Machine Learning', duration: '8 hours', lessons: 16),
          ],
        ),
        Course(
          id: 4,
          title: 'AI & Machine Learning',
          code: 'CS-404',
          term: 'Summer 2024',
          status: 'Active',
          isFavorite: true,
          backgroundColor: AppColors.courseOrange,
          color: AppColors.courseOrange,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: false,
          duration: 16,
          modules: [
            CourseModule(
                title: 'AI Fundamentals', duration: '5 hours', lessons: 10),
            CourseModule(
                title: 'Neural Networks', duration: '8 hours', lessons: 16),
            CourseModule(
                title: 'Deep Learning', duration: '10 hours', lessons: 20),
          ],
        ),
        Course(
          id: 5,
          title: 'Mobile App Development',
          code: 'CS-405',
          term: 'Fall 2024',
          status: 'Active',
          isFavorite: false,
          backgroundColor: AppColors.courseIndigo,
          color: AppColors.courseIndigo,
          backgroundImage: '',
          hasAudio: false,
          hasNotes: true,
          hasSettings: true,
          duration: 12,
          modules: [
            CourseModule(
                title: 'iOS Development', duration: '6 hours', lessons: 12),
            CourseModule(
                title: 'Android Development', duration: '6 hours', lessons: 12),
            CourseModule(
                title: 'Cross-platform Apps', duration: '8 hours', lessons: 16),
          ],
        ),
        Course(
          id: 6,
          title: 'Cybersecurity',
          code: 'CS-406',
          term: 'Spring 2024',
          status: 'Active',
          isFavorite: true,
          backgroundColor: AppColors.coursePurple,
          color: AppColors.coursePurple,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 10,
          modules: [
            CourseModule(
                title: 'Security Fundamentals',
                duration: '4 hours',
                lessons: 8),
            CourseModule(
                title: 'Network Security', duration: '6 hours', lessons: 12),
            CourseModule(
                title: 'Cryptography', duration: '5 hours', lessons: 10),
          ],
        ),
        Course(
          id: 7,
          title: 'Cloud Computing',
          code: 'CS-407',
          term: 'Summer 2024',
          status: 'Active',
          isFavorite: false,
          backgroundColor: AppColors.courseGreen,
          color: AppColors.courseGreen,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 8,
          modules: [
            CourseModule(
                title: 'Cloud Fundamentals', duration: '3 hours', lessons: 6),
            CourseModule(
                title: 'AWS Services', duration: '6 hours', lessons: 12),
            CourseModule(
                title: 'Azure Platform', duration: '5 hours', lessons: 10),
          ],
        ),
        Course(
          id: 8,
          title: 'Blockchain Development',
          code: 'CS-408',
          term: 'Fall 2024',
          status: 'Active',
          isFavorite: true,
          backgroundColor: AppColors.coursePink,
          color: AppColors.coursePink,
          backgroundImage: '',
          hasAudio: false,
          hasNotes: true,
          hasSettings: true,
          duration: 12,
          modules: [
            CourseModule(
                title: 'Blockchain Basics', duration: '4 hours', lessons: 8),
            CourseModule(
                title: 'Smart Contracts', duration: '6 hours', lessons: 12),
            CourseModule(
                title: 'Ethereum Development',
                duration: '8 hours',
                lessons: 16),
          ],
        ),
        Course(
          id: 9,
          title: 'Game Development',
          code: 'CS-409',
          term: 'Spring 2024',
          status: 'Active',
          isFavorite: false,
          backgroundColor: AppColors.courseOrange,
          color: AppColors.courseOrange,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 14,
          modules: [
            CourseModule(
                title: 'Game Design Principles',
                duration: '5 hours',
                lessons: 10),
            CourseModule(
                title: 'Unity Engine', duration: '8 hours', lessons: 16),
            CourseModule(
                title: '3D Modeling', duration: '6 hours', lessons: 12),
          ],
        ),
        Course(
          id: 10,
          title: 'UI/UX Design',
          code: 'CS-410',
          term: 'Summer 2024',
          status: 'Active',
          isFavorite: true,
          backgroundColor: AppColors.courseIndigo,
          color: AppColors.courseIndigo,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 10,
          modules: [
            CourseModule(
                title: 'Design Principles', duration: '4 hours', lessons: 8),
            CourseModule(
                title: 'User Research', duration: '5 hours', lessons: 10),
            CourseModule(
                title: 'Wireframing', duration: '6 hours', lessons: 12),
          ],
        ),
        Course(
          id: 11,
          title: 'DevOps Engineering',
          code: 'CS-411',
          term: 'Fall 2024',
          status: 'Active',
          isFavorite: false,
          backgroundColor: AppColors.coursePurple,
          color: AppColors.coursePurple,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 12,
          modules: [
            CourseModule(
                title: 'CI/CD Pipelines', duration: '5 hours', lessons: 10),
            CourseModule(
                title: 'Docker & Containers', duration: '6 hours', lessons: 12),
            CourseModule(
                title: 'Kubernetes Orchestration',
                duration: '8 hours',
                lessons: 16),
          ],
        ),
        Course(
          id: 12,
          title: 'Full Stack Development',
          code: 'CS-412',
          term: 'Spring 2024',
          status: 'Active',
          isFavorite: true,
          backgroundColor: AppColors.coursePink,
          color: AppColors.coursePink,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 14,
          modules: [
            CourseModule(
                title: 'Frontend Development',
                duration: '6 hours',
                lessons: 12),
            CourseModule(
                title: 'Backend APIs', duration: '8 hours', lessons: 16),
            CourseModule(
                title: 'Database Design', duration: '5 hours', lessons: 10),
          ],
        ),
        Course(
          id: 13,
          title: 'Data Engineering',
          code: 'CS-413',
          term: 'Summer 2024',
          status: 'Active',
          isFavorite: false,
          backgroundColor: AppColors.courseGreen,
          color: AppColors.courseGreen,
          backgroundImage: '',
          hasAudio: false,
          hasNotes: true,
          hasSettings: true,
          duration: 16,
          modules: [
            CourseModule(
                title: 'Data Pipeline Design',
                duration: '7 hours',
                lessons: 14),
            CourseModule(
                title: 'ETL Processes', duration: '8 hours', lessons: 16),
            CourseModule(
                title: 'Data Warehousing', duration: '6 hours', lessons: 12),
          ],
        ),
        Course(
          id: 14,
          title: 'Software Architecture',
          code: 'CS-414',
          term: 'Fall 2024',
          status: 'Active',
          isFavorite: true,
          backgroundColor: AppColors.courseOrange,
          color: AppColors.courseOrange,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 12,
          modules: [
            CourseModule(
                title: 'Architecture Patterns',
                duration: '6 hours',
                lessons: 12),
            CourseModule(
                title: 'Microservices Design',
                duration: '8 hours',
                lessons: 16),
            CourseModule(
                title: 'System Design', duration: '7 hours', lessons: 14),
          ],
        ),
        Course(
          id: 15,
          title: 'Mobile Game Development',
          code: 'CS-415',
          term: 'Spring 2024',
          status: 'Active',
          isFavorite: false,
          backgroundColor: AppColors.courseIndigo,
          color: AppColors.courseIndigo,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 14,
          modules: [
            CourseModule(
                title: 'Game Mechanics', duration: '5 hours', lessons: 10),
            CourseModule(
                title: 'Mobile Optimization', duration: '6 hours', lessons: 12),
            CourseModule(
                title: 'Monetization Strategies',
                duration: '4 hours',
                lessons: 8),
          ],
        ),
        Course(
          id: 16,
          title: 'Machine Learning Operations',
          code: 'CS-416',
          term: 'Summer 2024',
          status: 'Active',
          isFavorite: true,
          backgroundColor: AppColors.coursePurple,
          color: AppColors.coursePurple,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 12,
          modules: [
            CourseModule(
                title: 'ML Model Deployment', duration: '6 hours', lessons: 12),
            CourseModule(
                title: 'Model Monitoring', duration: '5 hours', lessons: 10),
            CourseModule(title: 'A/B Testing', duration: '4 hours', lessons: 8),
          ],
        ),
        Course(
          id: 17,
          title: 'Web3 Development',
          code: 'CS-417',
          term: 'Fall 2024',
          status: 'Active',
          isFavorite: false,
          backgroundColor: AppColors.coursePink,
          color: AppColors.coursePink,
          backgroundImage: '',
          hasAudio: false,
          hasNotes: true,
          hasSettings: true,
          duration: 16,
          modules: [
            CourseModule(
                title: 'Web3 Fundamentals', duration: '5 hours', lessons: 10),
            CourseModule(
                title: 'DApp Development', duration: '8 hours', lessons: 16),
            CourseModule(
                title: 'Smart Contract Security',
                duration: '6 hours',
                lessons: 12),
          ],
        ),
        Course(
          id: 18,
          title: 'Cloud Native Applications',
          code: 'CS-418',
          term: 'Spring 2024',
          status: 'Active',
          isFavorite: true,
          backgroundColor: AppColors.courseGreen,
          color: AppColors.courseGreen,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 10,
          modules: [
            CourseModule(
                title: 'Cloud Architecture', duration: '4 hours', lessons: 8),
            CourseModule(
                title: 'Serverless Computing',
                duration: '6 hours',
                lessons: 12),
            CourseModule(
                title: 'Microservices', duration: '8 hours', lessons: 16),
          ],
        ),
        Course(
          id: 19,
          title: 'Augmented Reality Development',
          code: 'CS-419',
          term: 'Summer 2024',
          status: 'Active',
          isFavorite: false,
          backgroundColor: AppColors.courseOrange,
          color: AppColors.courseOrange,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 14,
          modules: [
            CourseModule(
                title: 'AR Fundamentals', duration: '5 hours', lessons: 10),
            CourseModule(
                title: 'ARKit Development', duration: '7 hours', lessons: 14),
            CourseModule(
                title: 'ARCore Development', duration: '6 hours', lessons: 12),
          ],
        ),
        Course(
          id: 20,
          title: 'Internet of Things',
          code: 'CS-420',
          term: 'Fall 2024',
          status: 'Active',
          isFavorite: true,
          backgroundColor: AppColors.courseIndigo,
          color: AppColors.courseIndigo,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 12,
          modules: [
            CourseModule(
                title: 'IoT Architecture', duration: '4 hours', lessons: 8),
            CourseModule(
                title: 'Sensor Networks', duration: '6 hours', lessons: 12),
            CourseModule(
                title: 'Edge Computing', duration: '5 hours', lessons: 10),
          ],
        ),
        Course(
          id: 21,
          title: 'Natural Language Processing',
          code: 'CS-421',
          term: 'Spring 2024',
          status: 'Active',
          isFavorite: false,
          backgroundColor: AppColors.coursePurple,
          color: AppColors.coursePurple,
          backgroundImage: '',
          hasAudio: false,
          hasNotes: true,
          hasSettings: true,
          duration: 16,
          modules: [
            CourseModule(
                title: 'NLP Fundamentals', duration: '6 hours', lessons: 12),
            CourseModule(
                title: 'Text Processing', duration: '7 hours', lessons: 14),
            CourseModule(
                title: 'Language Models', duration: '8 hours', lessons: 16),
          ],
        ),
        Course(
          id: 22,
          title: 'Computer Vision',
          code: 'CS-422',
          term: 'Summer 2024',
          status: 'Active',
          isFavorite: true,
          backgroundColor: AppColors.coursePink,
          color: AppColors.coursePink,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 14,
          modules: [
            CourseModule(
                title: 'Image Processing', duration: '5 hours', lessons: 10),
            CourseModule(
                title: 'Object Detection', duration: '7 hours', lessons: 14),
            CourseModule(
                title: 'Face Recognition', duration: '6 hours', lessons: 12),
          ],
        ),
        Course(
          id: 23,
          title: 'Quantum Computing',
          code: 'CS-423',
          term: 'Fall 2024',
          status: 'Active',
          isFavorite: false,
          backgroundColor: AppColors.courseGreen,
          color: AppColors.courseGreen,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 18,
          modules: [
            CourseModule(
                title: 'Quantum Mechanics', duration: '8 hours', lessons: 16),
            CourseModule(
                title: 'Quantum Algorithms', duration: '10 hours', lessons: 20),
            CourseModule(
                title: 'Quantum Programming', duration: '6 hours', lessons: 12),
          ],
        ),
        Course(
          id: 24,
          title: 'Robotics Programming',
          code: 'CS-424',
          term: 'Spring 2024',
          status: 'Active',
          isFavorite: true,
          backgroundColor: AppColors.courseOrange,
          color: AppColors.courseOrange,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 16,
          modules: [
            CourseModule(
                title: 'Robot Kinematics', duration: '6 hours', lessons: 12),
            CourseModule(
                title: 'Path Planning', duration: '7 hours', lessons: 14),
            CourseModule(
                title: 'Computer Vision for Robots',
                duration: '8 hours',
                lessons: 16),
          ],
        ),
        Course(
          id: 25,
          title: 'Digital Marketing Analytics',
          code: 'CS-425',
          term: 'Summer 2024',
          status: 'Active',
          isFavorite: false,
          backgroundColor: AppColors.courseIndigo,
          color: AppColors.courseIndigo,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
          duration: 10,
          modules: [
            CourseModule(
                title: 'Marketing Analytics', duration: '4 hours', lessons: 8),
            CourseModule(title: 'SEO & SEM', duration: '6 hours', lessons: 12),
            CourseModule(
                title: 'Social Media Analytics',
                duration: '5 hours',
                lessons: 10),
          ],
        ),
      ];

  Future<void> updateCourse(Course course) async {
    try {
      final db = await database;
      await db.update(
        'courses',
        course.toMap(),
        where: 'id = ?',
        whereArgs: [course.id],
      );
    } catch (e) {
      print('Error updating course: $e');
    }
  }

  Future<void> toggleFavorite(int courseId) async {
    try {
      final db = await database;
      final List<Map<String, dynamic>> maps = await db.query(
        'courses',
        where: 'id = ?',
        whereArgs: [courseId],
      );

      if (maps.isNotEmpty) {
        final currentFavorite = maps.first['isFavorite'] == 1;
        await db.update(
          'courses',
          {'isFavorite': currentFavorite ? 0 : 1},
          where: 'id = ?',
          whereArgs: [courseId],
        );
      }
    } catch (e) {
      print('Error toggling favorite: $e');
    }
  }

  Future<User?> getUser() async {
    try {
      final db = await database;
      final List<Map<String, dynamic>> maps = await db.query('users', limit: 1);
      if (maps.isNotEmpty) {
        return User.fromMap(maps.first);
      }
      return null;
    } catch (e) {
      print('Error loading user: $e');
      // Return mock user if database fails
      return User(
        id: 1,
        name: 'John Doe',
        email: 'john.doe@nyu.edu',
        language: AppStrings.english,
        profileImage: '',
      );
    }
  }

  Future<void> updateUserLanguage(String language) async {
    try {
      final db = await database;
      await db.update(
        'users',
        {'language': language},
        where: 'id = ?',
        whereArgs: [1],
      );
    } catch (e) {
      print('Error updating user language: $e');
    }
  }

  // Todo items methods
  Future<List<TodoItem>> getTodoItems() async {
    try {
      final db = await database;
      final List<Map<String, dynamic>> maps = await db.query('todo_items');
      return List.generate(maps.length, (i) => TodoItem.fromMap(maps[i]));
    } catch (e) {
      print('Error loading todo items: $e');
      return _getMockTodoItems();
    }
  }

  List<TodoItem> _getMockTodoItems() => [
        TodoItem(
          id: 1,
          title: AppStrings.completeProjectProposal,
          isCompleted: true,
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
          completedAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
        TodoItem(
          id: 2,
          title: AppStrings.reviewCodeChanges,
          isCompleted: false,
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
        TodoItem(
          id: 3,
          title: AppStrings.scheduleTeamMeeting,
          isCompleted: false,
          createdAt: DateTime.now(),
        ),
        TodoItem(
          id: 4,
          title: AppStrings.updateDocumentation,
          isCompleted: true,
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
          completedAt: DateTime.now().subtract(const Duration(hours: 6)),
        ),
        TodoItem(
          id: 5,
          title: AppStrings.preparePresentation,
          isCompleted: false,
          createdAt: DateTime.now(),
        ),
      ];

  Future<void> toggleTodoItem(int todoId) async {
    try {
      final db = await database;
      final List<Map<String, dynamic>> maps = await db.query(
        'todo_items',
        where: 'id = ?',
        whereArgs: [todoId],
      );

      if (maps.isNotEmpty) {
        final currentCompleted = maps.first['isCompleted'] == 1;
        await db.update(
          'todo_items',
          {
            'isCompleted': currentCompleted ? 0 : 1,
            'completedAt':
                currentCompleted ? null : DateTime.now().millisecondsSinceEpoch,
          },
          where: 'id = ?',
          whereArgs: [todoId],
        );
      }
    } catch (e) {
      print('Error toggling todo item: $e');
    }
  }

  // Announcements methods
  Future<List<Announcement>> getAnnouncements() async {
    try {
      final db = await database;
      final List<Map<String, dynamic>> maps = await db.query('announcements');
      return List.generate(maps.length, (i) => Announcement.fromMap(maps[i]));
    } catch (e) {
      print('Error loading announcements: $e');
      return _getMockAnnouncements();
    }
  }

  List<Announcement> _getMockAnnouncements() => [
        Announcement(
          id: 1,
          title: AppStrings.systemMaintenance,
          message: AppStrings.scheduledMaintenance,
          icon: Icons.warning,
          color: AppColors.orange,
          createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        ),
        Announcement(
          id: 2,
          title: AppStrings.newFeature,
          message: AppStrings.dashboardAnalytics,
          icon: Icons.new_releases,
          color: AppColors.green,
          createdAt: DateTime.now().subtract(const Duration(hours: 4)),
        ),
        Announcement(
          id: 3,
          title: AppStrings.holidayNotice,
          message: AppStrings.officeClosed,
          icon: Icons.event,
          color: AppColors.blue,
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          isRead: true,
        ),
        Announcement(
          id: 4,
          title: AppStrings.securityUpdate,
          message: AppStrings.updatePassword,
          icon: Icons.security,
          color: AppColors.pink,
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
        ),
        Announcement(
          id: 5,
          title: AppStrings.trainingSession,
          message: AppStrings.flutterWorkshop,
          icon: Icons.school,
          color: AppColors.gold,
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
        ),
      ];

  Future<void> markAnnouncementAsRead(int announcementId) async {
    try {
      final db = await database;
      await db.update(
        'announcements',
        {'isRead': 1},
        where: 'id = ?',
        whereArgs: [announcementId],
      );
    } catch (e) {
      print('Error marking announcement as read: $e');
    }
  }
}
