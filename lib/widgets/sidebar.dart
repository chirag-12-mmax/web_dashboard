import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/dashboard_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_strings.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  static const double collapsedWidth = 70.0;
  static const double expandedWidth = 190.0;

  final List<_SidebarItem> items = const [
    _SidebarItem(icon: Icons.dashboard, label: AppStrings.dashboard),
    _SidebarItem(icon: Icons.list, label: AppStrings.list),
    _SidebarItem(icon: Icons.calendar_today, label: AppStrings.calendar),
    _SidebarItem(icon: Icons.volume_up, label: AppStrings.audio),
    _SidebarItem(icon: Icons.edit, label: AppStrings.edit),
    _SidebarItem(icon: Icons.people, label: AppStrings.people),
    _SidebarItem(icon: Icons.mail, label: AppStrings.mail),
    _SidebarItem(icon: Icons.history, label: AppStrings.history),
    _SidebarItem(icon: Icons.help, label: AppStrings.help),
  ];

  @override
  Widget build(BuildContext context) => Consumer<DashboardProvider>(
        builder: (context, provider, child) {
          final bool isCollapsed = !provider.isSidebarHovered;

          return MouseRegion(
            onEnter: (_) => provider.setSidebarHovered(true),
            onExit: (_) => provider.setSidebarHovered(false),
            child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: isCollapsed ? collapsedWidth : expandedWidth,
                decoration: BoxDecoration(
                  color: AppColors.gold,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(2, 0),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    _buildMenuItem(
                      icon: Icons.eco,
                      label: AppStrings.logo,
                      isCollapsed: isCollapsed,
                      isSelected: false,
                      onTap: null,
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                    !isCollapsed ? 15 : 360),
                                color: AppColors.white.withOpacity(0.2),
                              ),
                              child: Wrap(
                                children: List.generate(
                                  items.length,
                                  (index) => _buildMenuItem(
                                    icon: items[index].icon,
                                    label: items[index].label,
                                    isCollapsed: isCollapsed,
                                    isSelected:
                                        provider.selectedSidebarIndex == index,
                                    onTap: () =>
                                        provider.setSelectedSidebarIndex(index),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: isCollapsed
                                    ? AppColors.white.withOpacity(0.2)
                                    : null,
                                shape: isCollapsed
                                    ? BoxShape.circle
                                    : BoxShape.rectangle,
                              ),
                              child: _buildMenuItem(
                                icon: Icons.search,
                                label: AppStrings.search,
                                isCollapsed: isCollapsed,
                                isSelected: false,
                                onTap: null,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: isCollapsed
                                    ? AppColors.white.withOpacity(0.2)
                                    : null,
                                shape: isCollapsed
                                    ? BoxShape.circle
                                    : BoxShape.rectangle,
                              ),
                              child: _buildMenuItem(
                                icon: Icons.logout,
                                label: AppStrings.logout,
                                isCollapsed: isCollapsed,
                                isSelected: false,
                                onTap: null,
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                    ),
                  ],
                )),
          );
        },
      );

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required bool isCollapsed,
    required bool isSelected,
    required VoidCallback? onTap,
  }) {
    final Color iconColor = isSelected ? AppColors.gold : AppColors.white70;
    final Color textColor = isSelected ? AppColors.gold : AppColors.white70;
    final Color bgColor = isSelected ? AppColors.white : Colors.transparent;

    Widget content = InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 5,
          horizontal: isCollapsed ? 0 : 5,
        ),
        child: Row(
          mainAxisAlignment:
              isCollapsed ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: bgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 18),
            ),
            if (!isCollapsed) ...[
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ],
        ),
      ),
    );

    return isCollapsed
        ? Tooltip(
            message: label,
            waitDuration: const Duration(milliseconds: 100),
            child: content,
          )
        : content;
  }

  Widget _buildToggleButton(DashboardProvider provider, bool isCollapsed) {
    Widget icon =
        const Icon(Icons.arrow_forward, color: Colors.white, size: 18);

    Widget content = InkWell(
      onTap: provider.toggleSidebar,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: icon,
            ),
            if (!isCollapsed) ...[
              const SizedBox(width: 12),
              const Text(
                'Toggle',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );

    return isCollapsed ? Tooltip(message: 'Toggle', child: content) : content;
  }
}

class _SidebarItem {
  final IconData icon;
  final String label;

  const _SidebarItem({
    required this.icon,
    required this.label,
  });
}
