import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../utils/app_styles.dart';
import '../providers/dashboard_provider.dart';
import '../models/course.dart';
import '../screens/course_details_screen.dart';

class CourseCard extends StatefulWidget {
  final String title;
  final String code;
  final String term;
  final Color color;
  final bool closed;
  final bool favorite;
  final String? image;
  final VoidCallback? onFavoriteToggle;
  final Course? course; // Optional course object for navigation

  const CourseCard({
    super.key,
    required this.title,
    required this.code,
    required this.term,
    required this.color,
    required this.closed,
    required this.favorite,
    this.image,
    this.onFavoriteToggle,
    this.course,
  });

  @override
  State<CourseCard> createState() => _CourseCardState();
}

class _CourseCardState extends State<CourseCard> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _heartAnimationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _heartScaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _heartAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(-2.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));

    _heartScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.3,
    ).animate(CurvedAnimation(
      parent: _heartAnimationController,
      curve: Curves.elasticOut,
    ));

    // Start animation after a small delay
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        _animationController.forward();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _heartAnimationController.dispose();
    super.dispose();
  }

  void _onHeartTap() {
    // Trigger heart bounce animation
    _heartAnimationController.forward().then((_) {
      _heartAnimationController.reverse();
    });

    // Call the original callback
    widget.onFavoriteToggle?.call();
  }

  @override
  Widget build(BuildContext context) => Consumer<DashboardProvider>(
      builder: (context, provider, child) => AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) => Transform.scale(
                scale: _scaleAnimation.value,
                child: GestureDetector(
                  onTap: () {
                    if (widget.course != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              CourseDetailsScreen(course: widget.course!),
                        ),
                      );
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: provider.isDarkMode
                          ? AppDarkColors.surface
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: provider.isDarkMode
                              ? Colors.white.withOpacity(0.1)
                              : Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Top image or color block
                            Container(
                              height: 120,
                              decoration: BoxDecoration(
                                color:
                                    widget.image != null ? null : widget.color,
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(12)),
                              ),
                              child: widget.image != null
                                  ? ClipRRect(
                                      borderRadius: const BorderRadius.vertical(
                                          top: Radius.circular(12)),
                                      child: Image.asset(
                                        widget.image!,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : null,
                            ),

                            // Content
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SlideTransition(
                                      position: _slideAnimation,
                                      child: Text(
                                        widget.title,
                                        style: TextStyle(
                                          color: widget.closed
                                              ? (provider.isDarkMode
                                                  ? AppDarkColors.textSecondary
                                                  : Colors.grey[600])
                                              : (provider.isDarkMode
                                                  ? AppDarkColors.textPrimary
                                                  : Colors.black87),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    SlideTransition(
                                      position: _slideAnimation,
                                      child: Text(
                                        widget.code,
                                        style: TextStyle(
                                          color: provider.isDarkMode
                                              ? AppDarkColors.textSecondary
                                              : Colors.grey[600],
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                    SlideTransition(
                                      position: _slideAnimation,
                                      child: Row(
                                        children: [
                                          Icon(Icons.volume_up,
                                              size: 22,
                                              color: provider.isDarkMode
                                                  ? AppDarkColors.textSecondary
                                                  : Colors.grey[600]),
                                          const SizedBox(width: 12),
                                          Icon(Icons.insert_drive_file,
                                              size: 22,
                                              color: provider.isDarkMode
                                                  ? AppDarkColors.textSecondary
                                                  : Colors.grey[600]),
                                          const Spacer(),
                                          Icon(Icons.more_vert,
                                              size: 22,
                                              color: provider.isDarkMode
                                                  ? AppDarkColors.textSecondary
                                                  : Colors.grey[600]),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        // Favorite button
                        Positioned(
                          right: 15,
                          top: 10,
                          child: GestureDetector(
                            onTap: _onHeartTap,
                            child: AnimatedBuilder(
                              animation: _heartScaleAnimation,
                              builder: (context, child) => Transform.scale(
                                scale: _heartScaleAnimation.value,
                                child: Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: provider.isDarkMode
                                        ? AppDarkColors.surface
                                        : AppColors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: widget.color),
                                  ),
                                  child: Icon(
                                    widget.favorite
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: widget.favorite
                                        ? Colors.red
                                        : (provider.isDarkMode
                                            ? AppDarkColors.textSecondary
                                            : Colors.grey[400]),
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Term/Closed tag
                        Positioned(
                          left: 10,
                          top: 105,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 3, horizontal: 8),
                            decoration: BoxDecoration(
                              color: provider.isDarkMode
                                  ? AppDarkColors.surface
                                  : AppColors.white,
                              borderRadius: BorderRadius.circular(360),
                              border: Border.all(color: widget.color),
                            ),
                            child: Text(
                              widget.closed ? "Closed" : widget.term,
                              style: TextStyle(color: widget.color),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )));
}
