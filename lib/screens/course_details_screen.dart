import 'package:flutter/material.dart';
import '../models/course.dart';
import '../utils/app_strings.dart';
import '../utils/app_styles.dart';
import '../utils/theme_manager.dart';

class CourseDetailsScreen extends StatefulWidget {
  final Course course;

  const CourseDetailsScreen({
    Key? key,
    required this.course,
  }) : super(key: key);

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen>
    with TickerProviderStateMixin {
  late AnimationController _heartAnimationController;
  late Animation<double> _heartScaleAnimation;

  @override
  void initState() {
    super.initState();
    _heartAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _heartScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.3,
    ).animate(CurvedAnimation(
      parent: _heartAnimationController,
      curve: Curves.elasticOut,
    ));
  }

  @override
  void dispose() {
    _heartAnimationController.dispose();
    super.dispose();
  }

  void _onHeartTap() {
    // Trigger heart bounce animation
    _heartAnimationController.forward().then((_) {
      _heartAnimationController.reverse();
    });

    // Here you would typically call a callback to update the favorite state
    // For now, we'll just trigger the animation
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      backgroundColor: ThemeManager.backgroundColor,
      appBar: AppBar(
        title: Text(widget.course.title),
        backgroundColor: widget.course.backgroundColor,
        foregroundColor: ThemeManager.textWhite,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              widget.course.backgroundColor,
              widget.course.backgroundColor.withOpacity(0.8),
              ThemeManager.whiteColor,
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.paddingLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Course Header
              Container(
                padding: const EdgeInsets.all(AppDimensions.paddingLarge),
                decoration: BoxDecoration(
                  color: ThemeManager.textWhite.withOpacity(0.1),
                  borderRadius:
                      BorderRadius.circular(AppDimensions.radiusXLarge),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.course.title,
                            style: ThemeManager.headlineMedium.copyWith(
                              color: ThemeManager.textWhite,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: _onHeartTap,
                          child: AnimatedBuilder(
                            animation: _heartScaleAnimation,
                            builder: (context, child) => Transform.scale(
                              scale: _heartScaleAnimation.value,
                              child: Icon(
                                widget.course.isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: ThemeManager.textWhite,
                                size: AppDimensions.iconXLarge,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.marginMedium),
                    Text(
                      widget.course.code,
                      style: ThemeManager.bodyLarge.copyWith(
                        color: ThemeManager.textWhite.withOpacity(0.9),
                      ),
                    ),
                    const SizedBox(height: AppDimensions.paddingLarge),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingMedium,
                            vertical: AppDimensions.marginSmall,
                          ),
                          decoration: BoxDecoration(
                            color: widget.course.status ==
                                    AppStrings.courseStatusClosed
                                ? ThemeManager.closed
                                : ThemeManager.textWhite.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(
                                AppDimensions.radiusXXLarge),
                          ),
                          child: Text(
                            widget.course.status,
                            style: AppTextStyles.courseStatus,
                          ),
                        ),
                        const SizedBox(width: AppDimensions.paddingMedium),
                        Text(
                          widget.course.term,
                          style: ThemeManager.bodyMedium.copyWith(
                            color: ThemeManager.textWhite.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppDimensions.paddingXLarge),

              // Course Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildActionButton(
                    icon: Icons.volume_up,
                    label: AppStrings.audioAction,
                    onTap: () {},
                  ),
                  _buildActionButton(
                    icon: Icons.edit,
                    label: AppStrings.notesAction,
                    onTap: () {},
                  ),
                  _buildActionButton(
                    icon: Icons.folder,
                    label: AppStrings.filesAction,
                    onTap: () {},
                  ),
                  _buildActionButton(
                    icon: Icons.settings,
                    label: AppStrings.settingsAction,
                    onTap: () {},
                  ),
                ],
              ),

              const SizedBox(height: AppDimensions.paddingXLarge),

              // Course Description
              Container(
                padding: const EdgeInsets.all(AppDimensions.paddingLarge),
                decoration: BoxDecoration(
                  color: ThemeManager.whiteColor,
                  borderRadius:
                      BorderRadius.circular(AppDimensions.radiusXLarge),
                  boxShadow: ThemeManager.shadowMedium,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.courseDescription,
                      style: ThemeManager.headlineSmall,
                    ),
                    const SizedBox(height: AppDimensions.paddingLarge),
                    Text(
                      AppStrings.courseDescriptionText,
                      style: ThemeManager.bodyMedium.copyWith(
                        color: ThemeManager.textSecondaryColor,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppDimensions.paddingLarge),

              // Course Modules
              Container(
                padding: const EdgeInsets.all(AppDimensions.paddingLarge),
                decoration: BoxDecoration(
                  color: ThemeManager.whiteColor,
                  borderRadius:
                      BorderRadius.circular(AppDimensions.radiusXLarge),
                  boxShadow: ThemeManager.shadowMedium,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.courseModules,
                      style: ThemeManager.headlineSmall,
                    ),
                    const SizedBox(height: AppDimensions.paddingLarge),
                    _buildModuleItem(AppStrings.module1, AppStrings.hours2),
                    _buildModuleItem(AppStrings.module2, AppStrings.hours4),
                    _buildModuleItem(AppStrings.module3, AppStrings.hours6),
                    _buildModuleItem(AppStrings.module4, AppStrings.hours8),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
            vertical: AppDimensions.paddingLarge,
            horizontal: AppDimensions.paddingLarge),
        decoration: BoxDecoration(
          color: ThemeManager.textWhite.withOpacity(0.2),
          borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: ThemeManager.textWhite,
              size: AppDimensions.iconLarge,
            ),
            const SizedBox(height: AppDimensions.marginMedium),
            Text(
              label,
              style: ThemeManager.buttonSmall,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleItem(String title, String duration) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.paddingMedium),
      padding: const EdgeInsets.all(AppDimensions.paddingLarge),
      decoration: BoxDecoration(
        color: ThemeManager.cardBackgroundColor,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: widget.course.backgroundColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppDimensions.paddingMedium),
          Expanded(
            child: Text(
              title,
              style: ThemeManager.bodyMedium.copyWith(
                fontWeight: FontWeight.w500,
                color: ThemeManager.textPrimaryColor,
              ),
            ),
          ),
          Text(
            duration,
            style: ThemeManager.bodySmall.copyWith(
              color: ThemeManager.textSecondaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
