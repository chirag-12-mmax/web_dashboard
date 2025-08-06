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
        backgroundImage TEXT,
        hasAudio INTEGER,
        hasNotes INTEGER,
        hasSettings INTEGER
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
    // Sample courses
    final courses = [
      {
        'id': 1,
        'title': AppStrings.courseTitle,
        'code': AppStrings.courseCode,
        'term': AppStrings.courseTerm,
        'status': AppStrings.courseStatusClosed,
        'isFavorite': 0,
        'backgroundColor': AppColors.coursePurple.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
      },
      {
        'id': 2,
        'title': 'Advanced Mathematics',
        'code': 'MATH-301',
        'term': 'Fall 2024',
        'status': 'Active',
        'isFavorite': 1,
        'backgroundColor': AppColors.coursePink.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 0,
        'hasSettings': 1,
      },
      {
        'id': 3,
        'title': 'Computer Science',
        'code': 'CS-101',
        'term': 'Spring 2024',
        'status': 'Active',
        'isFavorite': 0,
        'backgroundColor': AppColors.courseGreen.value,
        'backgroundImage': '',
        'hasAudio': 0,
        'hasNotes': 1,
        'hasSettings': 1,
      },
      {
        'id': 4,
        'title': 'Physics Lab',
        'code': 'PHYS-201',
        'term': 'Summer 2024',
        'status': 'Active',
        'isFavorite': 1,
        'backgroundColor': AppColors.courseOrange.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 0,
      },
      {
        'id': 5,
        'title': 'English Literature',
        'code': 'ENG-150',
        'term': 'Fall 2024',
        'status': 'Active',
        'isFavorite': 0,
        'backgroundColor': AppColors.courseIndigo.value,
        'backgroundImage': '',
        'hasAudio': 0,
        'hasNotes': 1,
        'hasSettings': 1,
      },
      {
        'id': 6,
        'title': 'Chemistry',
        'code': 'CHEM-101',
        'term': 'Spring 2024',
        'status': 'Active',
        'isFavorite': 1,
        'backgroundColor': AppColors.coursePurple.value,
        'backgroundImage': '',
        'hasAudio': 1,
        'hasNotes': 1,
        'hasSettings': 1,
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
          title: AppStrings.courseTitle,
          code: AppStrings.courseCode,
          term: AppStrings.courseTerm,
          status: AppStrings.courseStatusClosed,
          isFavorite: false,
          backgroundColor: AppColors.coursePurple,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
        ),
        Course(
          id: 2,
          title: 'Advanced Mathematics',
          code: 'MATH-301',
          term: 'Fall 2024',
          status: 'Active',
          isFavorite: true,
          backgroundColor: AppColors.coursePink,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: false,
          hasSettings: true,
        ),
        Course(
          id: 3,
          title: 'Computer Science',
          code: 'CS-101',
          term: 'Spring 2024',
          status: 'Active',
          isFavorite: false,
          backgroundColor: AppColors.courseGreen,
          backgroundImage: '',
          hasAudio: false,
          hasNotes: true,
          hasSettings: true,
        ),
        Course(
          id: 4,
          title: 'Physics Lab',
          code: 'PHYS-201',
          term: 'Summer 2024',
          status: 'Active',
          isFavorite: true,
          backgroundColor: AppColors.courseOrange,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: false,
        ),
        Course(
          id: 5,
          title: 'English Literature',
          code: 'ENG-150',
          term: 'Fall 2024',
          status: 'Active',
          isFavorite: false,
          backgroundColor: AppColors.courseIndigo,
          backgroundImage: '',
          hasAudio: false,
          hasNotes: true,
          hasSettings: true,
        ),
        Course(
          id: 6,
          title: 'Chemistry',
          code: 'CHEM-101',
          term: 'Spring 2024',
          status: 'Active',
          isFavorite: true,
          backgroundColor: AppColors.coursePurple,
          backgroundImage: '',
          hasAudio: true,
          hasNotes: true,
          hasSettings: true,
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
