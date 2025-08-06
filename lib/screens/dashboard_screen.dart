import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_builder/responsive_builder.dart';

import '../providers/dashboard_provider.dart';
import '../widgets/sidebar.dart';
import '../widgets/top_header.dart';
import '../widgets/course_card.dart';
import '../widgets/right_sidebar.dart';
import '../utils/app_strings.dart';
import '../utils/app_colors.dart';
import '../utils/theme_manager.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().initializeData();
    });
  }

  @override
  Widget build(BuildContext context) => Consumer<DashboardProvider>(
      builder: (context, provider, child) => Scaffold(
          backgroundColor: ThemeManager.backgroundColor,
          body: ResponsiveBuilder(
              builder: (context, sizingInformation) => Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Sidebar(),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const TopHeader(),
                              Expanded(
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 25, vertical: 15),
                                  decoration: BoxDecoration(
                                    color: ThemeManager.surfaceColor,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: ThemeManager.textSecondaryColor,
                                        width: 0.5),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              AppStrings.dashboard,
                                              style: TextStyle(
                                                fontSize: 22,
                                                fontWeight: FontWeight.bold,
                                                color: ThemeManager
                                                    .textPrimaryColor,
                                              ),
                                            ),
                                            const Spacer(),
                                            Icon(Icons.menu,
                                                color: ThemeManager
                                                    .textSecondaryColor),
                                            const SizedBox(width: 16),
                                            Icon(Icons.more_vert,
                                                color: ThemeManager
                                                    .textSecondaryColor),
                                          ],
                                        ),
                                        Divider(
                                            color: ThemeManager
                                                .textSecondaryColor),
                                        Expanded(
                                          child: ScreenTypeLayout.builder(
                                            mobile: (_) => buildGrid(
                                                context, 1, sizingInformation),
                                            tablet: (_) => buildGrid(
                                                context, 2, sizingInformation),
                                            desktop: (_) => buildGrid(
                                                context, 3, sizingInformation),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const Footer()
                            ],
                          ),
                        ),
                        if (!sizingInformation.isMobile) const RightSidebar(),
                      ],
                    ),
                  ))));

  Widget buildGrid(BuildContext context, int crossAxisCount,
      SizingInformation sizingInformation) {
    const double spacing = 16;
    double itemHeight = sizingInformation.isMobile ? 180 : 350;

    final screenWidth = MediaQuery.of(context).size.width;
    final gridWidth = screenWidth - 300;
    final itemWidth =
        (gridWidth - (spacing * (crossAxisCount - 1))) / crossAxisCount;
    final aspectRatio = itemWidth / itemHeight;

    return Consumer<DashboardProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        return RefreshIndicator(
          onRefresh: () async {
            await provider.initializeData();
          },
          child: GridView.builder(
            itemCount: provider.courses.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: spacing,
              mainAxisSpacing: spacing,
              childAspectRatio: aspectRatio,
            ),
            itemBuilder: (context, index) {
              final course = provider.courses[index];
              return CourseCard(
                title: course.title,
                code: course.code,
                term: course.term,
                color: course.backgroundColor,
                closed: course.status == 'Closed',
                favorite: course.isFavorite,
                course: course,
                onFavoriteToggle: () => provider.toggleFavorite(course.id),
              );
            },
          ),
        );
      },
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) => Consumer<DashboardProvider>(
        builder: (context, provider, child) => Container(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 24),
          decoration: BoxDecoration(
            color: ThemeManager.surfaceColor,
            border: Border(
              top: BorderSide(color: ThemeManager.textSecondaryColor),
            ),
          ),
          child: ScreenTypeLayout.builder(
            mobile: (_) => buildColumnLayout(),
            tablet: (_) => buildColumnLayout(),
            desktop: (_) => buildRowLayout(),
          ),
        ),
      );

  Widget buildRowLayout() => Consumer<DashboardProvider>(
        builder: (context, provider, child) => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              AppStrings.avinyaaEdTech,
              style: TextStyle(
                color: AppColors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            Row(
              children: [
                FooterLink(AppStrings.privacyPolicy),
                const SizedBox(
                  width: 10,
                ),
                FooterLink(AppStrings.cookieNotice),
                const SizedBox(
                  width: 10,
                ),
                FooterLink(AppStrings.acceptableUserPolicy),
                const SizedBox(
                  width: 10,
                ),
                FooterLink(AppStrings.facebook),
                const SizedBox(
                  width: 10,
                ),
                FooterLink(AppStrings.xcom),
                const SizedBox(
                  width: 10,
                ),
              ],
            ),
          ],
        ),
      );

  Widget buildColumnLayout() => Consumer<DashboardProvider>(
        builder: (context, provider, child) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              AppStrings.avinyaaEdTech,
              style: TextStyle(
                color: AppColors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 0,
              runSpacing: 8,
              children: [
                FooterLink(AppStrings.privacyPolicy),
                const SizedBox(
                  width: 10,
                ),
                FooterLink(AppStrings.cookieNotice),
                const SizedBox(
                  width: 10,
                ),
                FooterLink(AppStrings.acceptableUserPolicy),
                const SizedBox(
                  width: 10,
                ),
                FooterLink(AppStrings.facebook),
                const SizedBox(
                  width: 10,
                ),
                FooterLink(AppStrings.xcom),
                const SizedBox(
                  width: 10,
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
        ),
      );
}

class FooterLink extends StatelessWidget {
  const FooterLink(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Consumer<DashboardProvider>(
        builder: (context, provider, child) => Text(
          text,
          style: TextStyle(
            color: ThemeManager.textSecondaryColor,
            fontSize: 10,
          ),
        ),
      );
}
