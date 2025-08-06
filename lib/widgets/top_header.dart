import 'package:flutter/material.dart';
import '../providers/dashboard_provider.dart';
import '../utils/app_strings.dart';
import '../utils/app_styles.dart';
import '../utils/theme_manager.dart';
import 'package:provider/provider.dart';

class TopHeader extends StatelessWidget {
  const TopHeader({super.key});

  @override
  Widget build(BuildContext context) => Consumer<DashboardProvider>(
        builder: (context, provider, child) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 25),
          height: AppDimensions.headerHeight,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.gold,
                width: 2,
              ),
              color: provider.isDarkMode
                  ? AppDarkColors.surface.withOpacity(0.3)
                  : AppColors.grey200.withOpacity(0.3)),
          child: LayoutBuilder(
            builder: (context, constraints) => _buildMobileHeader(provider),
          ),
        ),
      );

  Widget _buildMobileHeader(DashboardProvider provider) => Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium),
      child: Container(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                'Welcome, to NYU kreativespace, ${provider.user?.name ?? AppStrings.defaultUser}',
                style: ThemeManager.headerTitle.copyWith(
                    fontSize: 16, color: AppColors.primary, letterSpacing: 1.5),
              ),
            ),
            // Dark Mode Toggle
            GestureDetector(
              onTap: () => provider.toggleDarkMode(),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: provider.isDarkMode
                      ? AppDarkColors.surface.withOpacity(0.8)
                      : AppColors.white.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.gold, width: 1),
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    provider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                    key: ValueKey(provider.isDarkMode),
                    color: provider.isDarkMode
                        ? AppColors.orange
                        : AppColors.grey800,
                    size: 24,
                  ),
                ),
              ),
            ),
          ],
        ),
      ));
}
