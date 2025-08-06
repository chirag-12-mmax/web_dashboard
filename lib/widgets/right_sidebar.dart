import 'package:flutter/material.dart';
import '../providers/dashboard_provider.dart';
import 'package:provider/provider.dart';
import '../utils/app_strings.dart';
import '../utils/app_styles.dart';
import '../utils/app_strings.dart' as strings;
import 'package:intl/intl.dart';

class RightSidebar extends StatelessWidget {
  const RightSidebar({super.key});

  @override
  Widget build(BuildContext context) => Consumer<DashboardProvider>(
        builder: (context, provider, child) => Container(
            width: 280,
            decoration: BoxDecoration(
              color: provider.isDarkMode
                  ? AppDarkColors.surface.withOpacity(0.8)
                  : Colors.grey.withOpacity(0.2),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: provider.isDarkMode
                      ? Colors.black.withOpacity(0.3)
                      : Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(-2, 0),
                ),
              ],
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      const SizedBox(width: 16),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: provider.isDarkMode
                              ? AppDarkColors.surface
                              : AppColors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.notifications_none_outlined,
                          color: AppColors.gold,
                          size: 20,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.only(right: 0),
                        margin: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 8),
                        decoration: BoxDecoration(
                          color: provider.isDarkMode
                              ? AppDarkColors.surface
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(360),
                          border: Border.all(
                              color: provider.isDarkMode
                                  ? AppDarkColors.textSecondary
                                  : Colors.grey.shade300),
                        ),
                        child: DropdownButton<String>(
                          value: provider.user?.language ??
                              strings.AppStrings.english,
                          underline: Container(),
                          elevation: 0,
                          isDense: true,
                          borderRadius: BorderRadius.circular(15),
                          alignment: Alignment.center,
                          padding: const EdgeInsets.all(6),
                          selectedItemBuilder: (BuildContext context) => [
                            strings.AppStrings.english,
                            strings.AppStrings.spanish,
                            strings.AppStrings.french,
                          ]
                              .map((language) => Row(
                                    children: [
                                      const Icon(Icons.language, size: 22),
                                      const SizedBox(width: 8),
                                      Text(language),
                                    ],
                                  ))
                              .toList(),
                          items: [
                            DropdownMenuItem(
                              value: strings.AppStrings.english,
                              child: Text(strings.AppStrings.english),
                            ),
                            DropdownMenuItem(
                              value: strings.AppStrings.spanish,
                              child: Text(strings.AppStrings.spanish),
                            ),
                            DropdownMenuItem(
                              value: strings.AppStrings.french,
                              child: Text(strings.AppStrings.french),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              provider.updateUserLanguage(value);
                            }
                          },
                        ),
                      ),
                      const Spacer(),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(360),
                          color: provider.isDarkMode
                              ? AppDarkColors.surface
                              : AppColors.white,
                        ),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {},
                              child: Container(
                                width: 35,
                                height: 35,
                                decoration: BoxDecoration(
                                  color: provider.isDarkMode
                                      ? AppDarkColors.textSecondary
                                      : Colors.grey.shade300,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: provider.isDarkMode
                                          ? AppDarkColors.surface
                                          : AppColors.white,
                                      width: 2),
                                ),
                                child: provider.user?.profileImage.isNotEmpty ==
                                        true
                                    ? ClipOval(
                                        child: Image.asset(
                                          provider.user!.profileImage,
                                          fit: BoxFit.cover,
                                        ),
                                      )
                                    : const Icon(
                                        Icons.person,
                                        color: AppColors.grey600,
                                        size: 20,
                                      ),
                              ),
                            ),
                            const Icon(Icons.keyboard_arrow_down),
                            const SizedBox(width: 5)
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                    ],
                  ),
                  _buildExpandableSection(
                    title: strings.AppStrings.calendarTitle,
                    icon: Icons.calendar_today,
                    isExpanded: provider.isCalendarExpanded,
                    onToggle: () => provider.toggleCalendarExpansion(),
                    children: [
                      Container(
                        height: 300,
                        margin: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: provider.isDarkMode
                              ? AppDarkColors.surface
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              color: provider.isDarkMode
                                  ? AppDarkColors.textSecondary
                                  : AppColors.grey200),
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: const BoxDecoration(
                                color: AppColors.gold,
                                borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(8)),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    DateFormat('MMMM yyyy')
                                        .format(provider.focusedDate),
                                    style: const TextStyle(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.chevron_left,
                                            color: AppColors.white),
                                        onPressed: () =>
                                            provider.goToPreviousMonth(),
                                        iconSize: 20,
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.chevron_right,
                                            color: AppColors.white),
                                        onPressed: () =>
                                            provider.goToNextMonth(),
                                        iconSize: 20,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: List.generate(
                                  7,
                                  (index) => Expanded(
                                    child: Center(
                                      child: Text(
                                        AppStrings.weekdays[index],
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: provider.isDarkMode
                                                ? AppDarkColors.textPrimary
                                                : AppColors.grey800),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Builder(
                                builder: (context) {
                                  final firstDayOfMonth = DateTime(
                                      provider.focusedDate.year,
                                      provider.focusedDate.month,
                                      1);
                                  final daysInMonth = DateUtils.getDaysInMonth(
                                      provider.focusedDate.year,
                                      provider.focusedDate.month);
                                  final firstWeekday =
                                      firstDayOfMonth.weekday % 7;

                                  final totalCells = firstWeekday + daysInMonth;
                                  final rows = (totalCells / 7).ceil();
                                  final totalGridItems = rows * 7;

                                  return GridView.builder(
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 7,
                                      childAspectRatio: 1,
                                    ),
                                    itemCount: totalGridItems,
                                    itemBuilder: (context, index) {
                                      final dayNum = index - firstWeekday + 1;
                                      final isInMonth =
                                          dayNum > 0 && dayNum <= daysInMonth;

                                      final today = DateTime.now();
                                      final isToday = isInMonth &&
                                          provider.focusedDate.year ==
                                              today.year &&
                                          provider.focusedDate.month ==
                                              today.month &&
                                          dayNum == today.day;

                                      return Container(
                                        margin: const EdgeInsets.all(1),
                                        decoration: BoxDecoration(
                                          color: isToday
                                              ? AppColors.gold
                                              : Colors.transparent,
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                        child: Center(
                                          child: Text(
                                            isInMonth ? '$dayNum' : '',
                                            style: TextStyle(
                                              color: isToday
                                                  ? AppColors.white
                                                  : (provider.isDarkMode
                                                      ? AppDarkColors
                                                          .textPrimary
                                                      : AppColors.grey800),
                                              fontSize: 12,
                                              fontWeight: isToday
                                                  ? FontWeight.bold
                                                  : FontWeight.normal,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  _buildExpandableSection(
                    title: AppStrings.todoTitle,
                    icon: Icons.checklist,
                    isExpanded: provider.isTodoExpanded,
                    onToggle: () => provider.toggleTodoExpansion(),
                    children: [
                      Container(
                        height: 150,
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          color: provider.isDarkMode
                              ? AppDarkColors.surface
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ListView(
                          padding: const EdgeInsets.all(8),
                          children: [
                            _buildTodoItem(AppStrings.completeProjectProposal,
                                true, provider),
                            _buildTodoItem(
                                AppStrings.reviewCodeChanges, false, provider),
                            _buildTodoItem(AppStrings.scheduleTeamMeeting,
                                false, provider),
                            _buildTodoItem(
                                AppStrings.updateDocumentation, true, provider),
                            _buildTodoItem(AppStrings.preparePresentation,
                                false, provider),
                          ],
                        ),
                      ),
                    ],
                  ),
                  _buildExpandableSection(
                    title: AppStrings.announcementTitle,
                    icon: Icons.announcement,
                    isExpanded: provider.isAnnouncementsExpanded,
                    onToggle: () => provider.toggleAnnouncementsExpansion(),
                    badge: '05',
                    children: [
                      Container(
                        height: 200,
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          color: provider.isDarkMode
                              ? AppDarkColors.surface
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ListView(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          children: [
                            _buildAnnouncementItem(
                              AppStrings.systemMaintenance,
                              AppStrings.scheduledMaintenance,
                              Icons.warning,
                              AppColors.orange,
                              provider,
                            ),
                            _buildAnnouncementItem(
                              AppStrings.newFeature,
                              AppStrings.dashboardAnalytics,
                              Icons.new_releases,
                              AppColors.green,
                              provider,
                            ),
                            _buildAnnouncementItem(
                              AppStrings.holidayNotice,
                              AppStrings.officeClosed,
                              Icons.event,
                              AppColors.blue,
                              provider,
                            ),
                            _buildAnnouncementItem(
                              AppStrings.securityUpdate,
                              AppStrings.updatePassword,
                              Icons.security,
                              AppColors.pink,
                              provider,
                            ),
                            _buildAnnouncementItem(
                              AppStrings.trainingSession,
                              AppStrings.flutterWorkshop,
                              Icons.school,
                              AppColors.gold,
                              provider,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.only(
                        left: 10, bottom: 10, right: 10, top: 5),
                    decoration: BoxDecoration(
                      color: provider.isDarkMode
                          ? AppDarkColors.surface
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GridView.count(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            crossAxisCount: 5,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8,
                            childAspectRatio: 1,
                            children: [
                              _buildAccessibilityButton(
                                icon: Icons.description,
                                color: const Color(0xFFFFEB3B),
                                onTap: () {},
                              ),
                              _buildAccessibilityButton(
                                icon: Icons.smart_toy,
                                color: const Color(0xFF03A9F4),
                                label: AppStrings.ai,
                                onTap: () {},
                              ),
                              _buildAccessibilityButton(
                                icon: Icons.check_circle,
                                color: const Color(0xFF4CAF50),
                                onTap: () {},
                              ),
                              _buildAccessibilityButton(
                                icon: Icons.refresh,
                                color: const Color(0xFF9E9E9E),
                                onTap: () {},
                              ),
                              _buildAccessibilityButton(
                                icon: Icons.text_fields,
                                color: const Color(0xFF9C27B0),
                                label: AppStrings.tt,
                                onTap: () {},
                              ),
                              _buildAccessibilityButton(
                                icon: Icons.settings,
                                color: const Color(0xFFFF9800),
                                onTap: () {},
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            )),
      );

  Widget _buildTodoItem(
          String text, bool isCompleted, DashboardProvider provider) =>
      Container(
        margin: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            Icon(
              isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
              color: isCompleted
                  ? AppColors.green
                  : (provider.isDarkMode
                      ? AppDarkColors.textSecondary
                      : AppColors.grey600),
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: provider.isDarkMode
                      ? AppDarkColors.textPrimary
                      : AppColors.grey800,
                  fontSize: 12,
                  decoration: isCompleted ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
          ],
        ),
      );

  Widget _buildAnnouncementItem(String title, String message, IconData icon,
          Color color, DashboardProvider provider) =>
      Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: provider.isDarkMode
                          ? AppDarkColors.textPrimary
                          : AppColors.grey800,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    message,
                    style: TextStyle(
                      color: provider.isDarkMode
                          ? AppDarkColors.textSecondary
                          : AppColors.grey600,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _buildExpandableSection({
    required String title,
    required IconData icon,
    required bool isExpanded,
    required VoidCallback onToggle,
    String? badge,
    required List<Widget> children,
  }) =>
      Consumer<DashboardProvider>(
        builder: (context, provider, child) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color:
                provider.isDarkMode ? AppDarkColors.surface : Colors.grey[50],
            borderRadius: BorderRadius.circular(8),
          ),
          child: ExpansionTile(
            dense: true,
            title: Row(
              children: [
                Icon(icon,
                    size: 20,
                    color: provider.isDarkMode
                        ? AppDarkColors.textSecondary
                        : Colors.grey[700]),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: provider.isDarkMode
                          ? AppDarkColors.textPrimary
                          : Colors.grey[800],
                      fontSize: 14,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (badge != null) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF9800),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      '05',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            initiallyExpanded: isExpanded,
            onExpansionChanged: (expanded) => onToggle(),
            children: children,
          ),
        ),
      );

  Widget _buildAccessibilityButton({
    required IconData icon,
    required Color color,
    String? label,
    required VoidCallback onTap,
  }) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: label != null
                ? Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  )
                : Icon(
                    icon,
                    color: Colors.white,
                    size: 20,
                  ),
          ),
        ),
      );

  Widget _buildFooterLink(String text) => Text(
        text,
        style: TextStyle(
          fontSize: 10,
          color: Colors.grey[600],
        ),
      );
}
