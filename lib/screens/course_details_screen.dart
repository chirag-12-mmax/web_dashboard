import 'package:flutter/material.dart';
import '../models/course.dart';
import '../utils/app_styles.dart';
import '../providers/dashboard_provider.dart';
import 'package:provider/provider.dart';

class CourseDetailsScreen extends StatefulWidget {
  final Course course;

  const CourseDetailsScreen({super.key, required this.course});

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen>
    with TickerProviderStateMixin {
  late AnimationController _heartAnimationController;
  late Animation<double> _heartScaleAnimation;
  late AnimationController _fadeAnimationController;
  late Animation<double> _fadeAnimation;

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

    _fadeAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeAnimationController,
      curve: Curves.easeInOut,
    ));

    _fadeAnimationController.forward();
  }

  @override
  void dispose() {
    _heartAnimationController.dispose();
    _fadeAnimationController.dispose();
    super.dispose();
  }

  void _onHeartTap() {
    _heartAnimationController.forward().then((_) {
      _heartAnimationController.reverse();
    });
    // Toggle favorite status
    final provider = context.read<DashboardProvider>();
    provider.toggleCourseFavorite(widget.course.id);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardProvider>(
      builder: (context, provider, child) => Scaffold(
        backgroundColor: provider.isDarkMode
            ? AppDarkColors.background
            : AppColors.background,
        body: FadeTransition(
          opacity: _fadeAnimation,
          child: CustomScrollView(
            slivers: [
              _buildAppBar(context, provider),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildCourseHeader(provider),
                      const SizedBox(height: 32),
                      _buildCourseStats(provider),
                      const SizedBox(height: 32),
                      _buildCourseDescription(provider),
                      const SizedBox(height: 32),
                      _buildModulesSection(provider),
                      const SizedBox(height: 32),
                      _buildInstructorSection(provider),
                      const SizedBox(height: 32),
                      _buildReviewsSection(provider),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, DashboardProvider provider) {
    return SliverAppBar(
      expandedHeight: 200,
      floating: false,
      pinned: true,
      backgroundColor:
          provider.isDarkMode ? AppDarkColors.surface : AppColors.white,
      elevation: 0,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back,
          color: provider.isDarkMode
              ? AppDarkColors.textPrimary
              : AppColors.textPrimary,
        ),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: AnimatedBuilder(
            animation: _heartScaleAnimation,
            builder: (context, child) => Transform.scale(
              scale: _heartScaleAnimation.value,
              child: Icon(
                widget.course.isFavorite
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: widget.course.isFavorite
                    ? Colors.red
                    : (provider.isDarkMode
                        ? AppDarkColors.textSecondary
                        : Colors.grey[400]),
              ),
            ),
          ),
          onPressed: _onHeartTap,
        ),
        IconButton(
          icon: Icon(
            Icons.share,
            color: provider.isDarkMode
                ? AppDarkColors.textSecondary
                : Colors.grey[600],
          ),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(
            Icons.more_vert,
            color: provider.isDarkMode
                ? AppDarkColors.textSecondary
                : Colors.grey[600],
          ),
          onPressed: () {},
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                widget.course.color.withOpacity(0.8),
                widget.course.color.withOpacity(0.4),
              ],
            ),
          ),
          child: Center(
            child: Icon(
              _getCourseIcon(widget.course.title),
              size: 80,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCourseHeader(DashboardProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: widget.course.color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: widget.course.color.withOpacity(0.3)),
          ),
          child: Text(
            widget.course.term,
            style: TextStyle(
              color: widget.course.color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          widget.course.title,
          style: TextStyle(
            color: provider.isDarkMode
                ? AppDarkColors.textPrimary
                : AppColors.textPrimary,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          widget.course.code,
          style: TextStyle(
            color: provider.isDarkMode
                ? AppDarkColors.textSecondary
                : AppColors.textSecondary,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Icon(
              Icons.star,
              color: Colors.amber,
              size: 20,
            ),
            const SizedBox(width: 4),
            Text(
              '4.8',
              style: TextStyle(
                color: provider.isDarkMode
                    ? AppDarkColors.textPrimary
                    : AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '(2,847 reviews)',
              style: TextStyle(
                color: provider.isDarkMode
                    ? AppDarkColors.textSecondary
                    : AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCourseStats(DashboardProvider provider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: provider.isDarkMode ? AppDarkColors.surface : AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: provider.isDarkMode
                ? Colors.black.withOpacity(0.1)
                : Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildStatItem(
              'Duration',
              '${widget.course.duration} weeks',
              Icons.schedule,
              provider,
            ),
          ),
          Container(
            height: 40,
            width: 1,
            color: provider.isDarkMode
                ? AppDarkColors.textSecondary
                : Colors.grey[300],
          ),
          Expanded(
            child: _buildStatItem(
              'Modules',
              '${widget.course.modules.length}',
              Icons.book,
              provider,
            ),
          ),
          Container(
            height: 40,
            width: 1,
            color: provider.isDarkMode
                ? AppDarkColors.textSecondary
                : Colors.grey[300],
          ),
          Expanded(
            child: _buildStatItem(
              'Students',
              '1,234',
              Icons.people,
              provider,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
      String title, String value, IconData icon, DashboardProvider provider) {
    return Column(
      children: [
        Icon(
          icon,
          color: widget.course.color,
          size: 24,
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            color: provider.isDarkMode
                ? AppDarkColors.textPrimary
                : AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(
            color: provider.isDarkMode
                ? AppDarkColors.textSecondary
                : AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildCourseDescription(DashboardProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Course Description',
          style: TextStyle(
            color: provider.isDarkMode
                ? AppDarkColors.textPrimary
                : AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'This comprehensive course covers all aspects of modern software development, from basic concepts to advanced techniques. You\'ll learn practical skills through hands-on projects and real-world applications.',
          style: TextStyle(
            color: provider.isDarkMode
                ? AppDarkColors.textSecondary
                : AppColors.textSecondary,
            fontSize: 16,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildModulesSection(DashboardProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Course Modules',
          style: TextStyle(
            color: provider.isDarkMode
                ? AppDarkColors.textPrimary
                : AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.course.modules.length,
          itemBuilder: (context, index) {
            final module = widget.course.modules[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: provider.isDarkMode
                    ? AppDarkColors.surface
                    : AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: provider.isDarkMode
                      ? AppDarkColors.textSecondary
                      : Colors.grey[200]!,
                ),
              ),
              child: ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: widget.course.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.play_circle_outline,
                    color: widget.course.color,
                    size: 20,
                  ),
                ),
                title: Text(
                  module.title,
                  style: TextStyle(
                    color: provider.isDarkMode
                        ? AppDarkColors.textPrimary
                        : AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  '${module.duration} • ${module.lessons} lessons',
                  style: TextStyle(
                    color: provider.isDarkMode
                        ? AppDarkColors.textSecondary
                        : AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
                trailing: Icon(
                  Icons.chevron_right,
                  color: provider.isDarkMode
                      ? AppDarkColors.textSecondary
                      : Colors.grey[400],
                ),
                onTap: () {
                  // Navigate to module details
                },
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildInstructorSection(DashboardProvider provider) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: provider.isDarkMode ? AppDarkColors.surface : AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: provider.isDarkMode
                ? Colors.black.withOpacity(0.1)
                : Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Instructor',
            style: TextStyle(
              color: provider.isDarkMode
                  ? AppDarkColors.textPrimary
                  : AppColors.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: widget.course.color.withOpacity(0.1),
                child: Icon(
                  Icons.person,
                  color: widget.course.color,
                  size: 30,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dr. Sarah Johnson',
                      style: TextStyle(
                        color: provider.isDarkMode
                            ? AppDarkColors.textPrimary
                            : AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Senior Software Engineer',
                      style: TextStyle(
                        color: provider.isDarkMode
                            ? AppDarkColors.textSecondary
                            : AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          '4.9',
                          style: TextStyle(
                            color: provider.isDarkMode
                                ? AppDarkColors.textPrimary
                                : AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '• 15 courses',
                          style: TextStyle(
                            color: provider.isDarkMode
                                ? AppDarkColors.textSecondary
                                : AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  Icons.message,
                  color: widget.course.color,
                ),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReviewsSection(DashboardProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Student Reviews',
              style: TextStyle(
                color: provider.isDarkMode
                    ? AppDarkColors.textPrimary
                    : AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'View All',
                style: TextStyle(
                  color: widget.course.color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildReviewItem(
          'Alex Thompson',
          'Excellent course! The instructor explains complex concepts very clearly.',
          5,
          provider,
        ),
        const SizedBox(height: 12),
        _buildReviewItem(
          'Maria Garcia',
          'Great practical examples and hands-on projects. Highly recommended!',
          5,
          provider,
        ),
      ],
    );
  }

  Widget _buildReviewItem(
      String name, String comment, int rating, DashboardProvider provider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: provider.isDarkMode ? AppDarkColors.surface : AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: provider.isDarkMode
              ? AppDarkColors.textSecondary
              : Colors.grey[200]!,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: widget.course.color.withOpacity(0.1),
                child: Text(
                  name[0],
                  style: TextStyle(
                    color: widget.course.color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        color: provider.isDarkMode
                            ? AppDarkColors.textPrimary
                            : AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      children: List.generate(
                          5,
                          (index) => Icon(
                                index < rating ? Icons.star : Icons.star_border,
                                color: Colors.amber,
                                size: 16,
                              )),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            comment,
            style: TextStyle(
              color: provider.isDarkMode
                  ? AppDarkColors.textSecondary
                  : AppColors.textSecondary,
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getCourseIcon(String title) {
    if (title.toLowerCase().contains('flutter')) return Icons.mobile_friendly;
    if (title.toLowerCase().contains('web')) return Icons.web;
    if (title.toLowerCase().contains('data')) return Icons.analytics;
    if (title.toLowerCase().contains('ai')) return Icons.psychology;
    if (title.toLowerCase().contains('mobile')) return Icons.phone_android;
    return Icons.school;
  }
}
