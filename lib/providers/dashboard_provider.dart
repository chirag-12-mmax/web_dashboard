import 'package:flutter/material.dart';
import '../models/course.dart';
import '../models/user.dart';
import '../models/todo_item.dart';
import '../models/announcement.dart';
import '../services/database_helper.dart';
import '../utils/theme_manager.dart';

class DashboardProvider extends ChangeNotifier {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  List<Course> _courses = [];
  List<TodoItem> _todoItems = [];
  List<Announcement> _announcements = [];
  User? _user;
  bool _isLoading = false;
  bool _isSidebarCollapsed = false;
  bool _isCalendarExpanded = false;
  bool _isTodoExpanded = false;
  bool _isAnnouncementsExpanded = false;

  // Sidebar selection
  int _selectedSidebarIndex = 0;
  int get selectedSidebarIndex => _selectedSidebarIndex;
  void setSelectedSidebarIndex(int index) {
    if (_selectedSidebarIndex != index) {
      _selectedSidebarIndex = index;
      notifyListeners();
    }
  }

  // Getters
  List<Course> get courses => _courses;
  List<TodoItem> get todoItems => _todoItems;
  List<Announcement> get announcements => _announcements;
  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isDarkMode => ThemeManager.isDarkMode;
  bool get isSidebarCollapsed => _isSidebarCollapsed;
  bool get isCalendarExpanded => _isCalendarExpanded;
  bool get isTodoExpanded => _isTodoExpanded;
  bool get isAnnouncementsExpanded => _isAnnouncementsExpanded;

  // Initialize data
  Future<void> initializeData() async {
    _setLoading(true);
    try {
      await Future.wait([
        _loadCourses(),
        _loadTodoItems(),
        _loadAnnouncements(),
        _loadUser(),
      ]);
    } catch (e) {
      print('Error initializing data: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> _loadCourses() async {
    try {
      _courses = await _databaseHelper.getCourses();
      notifyListeners();
    } catch (e) {
      print('Error loading courses: $e');
    }
  }

  Future<void> _loadUser() async {
    try {
      _user = await _databaseHelper.getUser();
      notifyListeners();
    } catch (e) {
      print('Error loading user: $e');
    }
  }

  Future<void> _loadTodoItems() async {
    try {
      _todoItems = await _databaseHelper.getTodoItems();
      notifyListeners();
    } catch (e) {
      print('Error loading todo items: $e');
    }
  }

  Future<void> _loadAnnouncements() async {
    try {
      _announcements = await _databaseHelper.getAnnouncements();
      notifyListeners();
    } catch (e) {
      print('Error loading announcements: $e');
    }
  }

  // Toggle favorite
  Future<void> toggleFavorite(int courseId) async {
    try {
      await _databaseHelper.toggleFavorite(courseId);
      await _loadCourses(); // Reload courses to get updated state
    } catch (e) {
      print('Error toggling favorite: $e');
    }
  }

  // Toggle course favorite (alias for toggleFavorite)
  Future<void> toggleCourseFavorite(int courseId) async {
    await toggleFavorite(courseId);
  }

  // Toggle todo item
  Future<void> toggleTodoItem(int todoId) async {
    try {
      await _databaseHelper.toggleTodoItem(todoId);
      await _loadTodoItems(); // Reload todo items to get updated state
    } catch (e) {
      print('Error toggling todo item: $e');
    }
  }

  // Mark announcement as read
  Future<void> markAnnouncementAsRead(int announcementId) async {
    try {
      await _databaseHelper.markAnnouncementAsRead(announcementId);
      await _loadAnnouncements(); // Reload announcements to get updated state
    } catch (e) {
      print('Error marking announcement as read: $e');
    }
  }

  // Update user language
  Future<void> updateUserLanguage(String language) async {
    try {
      await _databaseHelper.updateUserLanguage(language);
      if (_user != null) {
        _user = _user!.copyWith(language: language);
        notifyListeners();
      }
    } catch (e) {
      print('Error updating user language: $e');
    }
  }

  // Toggle calendar expansion
  void toggleCalendarExpansion() {
    _isCalendarExpanded = !_isCalendarExpanded;
    notifyListeners();
  }

  // Toggle todo expansion
  void toggleTodoExpansion() {
    _isTodoExpanded = !_isTodoExpanded;
    notifyListeners();
  }

  // Toggle announcements expansion
  void toggleAnnouncementsExpansion() {
    _isAnnouncementsExpanded = !_isAnnouncementsExpanded;
    notifyListeners();
  }

  // Refresh courses
  Future<void> refreshCourses() async {
    await _loadCourses();
  }

  // Toggle dark mode
  void toggleDarkMode() {
    ThemeManager.toggleTheme();
    notifyListeners();
  }

  // Set dark mode
  void setDarkMode(bool isDark) {
    ThemeManager.setTheme(isDark);
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  bool _isSidebarHovered = false;
  bool get isSidebarHovered => _isSidebarHovered;
  void setSidebarHovered(bool hovered) {
    if (_isSidebarHovered != hovered) {
      _isSidebarHovered = hovered;
      notifyListeners();
    }
  }

  void toggleSidebar() {
    _isSidebarHovered = !_isSidebarHovered;
    notifyListeners();
  }

  DateTime _focusedDate = DateTime.now();

  DateTime get focusedDate => _focusedDate;

  void goToPreviousMonth() {
    _focusedDate = DateTime(_focusedDate.year, _focusedDate.month - 1);
    notifyListeners();
  }

  void goToNextMonth() {
    _focusedDate = DateTime(_focusedDate.year, _focusedDate.month + 1);
    notifyListeners();
  }
}
