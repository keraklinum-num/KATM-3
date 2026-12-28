import 'package:flutter/material.dart';
import '../constants/strings.dart';
import '../theme.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback onMenuTap;
  final VoidCallback? onBackTap;

  const AppHeader({
    super.key,
    required this.title,
    required this.onMenuTap,
    this.onBackTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  void _showInfoDialog(BuildContext context, String dialogTitle, String body) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(dialogTitle),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text(AppStrings.ok),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: onBackTap == null ? AppColors.primary : Colors.white,
      elevation: 0,
      centerTitle: onBackTap == null,
      toolbarHeight: 64,
      leading: IconButton(
        tooltip: onBackTap == null ? AppStrings.menuTooltip : 'Orqaga',
        icon: Icon(
          onBackTap == null ? Icons.menu_rounded : Icons.arrow_back_rounded,
          color: onBackTap == null ? Colors.white : AppColors.textPrimary,
        ),
        onPressed: onBackTap ?? onMenuTap,
      ),
      title: title == AppStrings.appName
          ? null
          : Text(
              title,
              style: TextStyle(
                color: onBackTap == null ? Colors.white : AppColors.textPrimary,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
      actions: [
        IconButton(
          tooltip: AppStrings.helpTitle,
          icon: const Icon(Icons.headset_mic_outlined, color: Colors.white),
          onPressed: () => _showInfoDialog(
            context,
            AppStrings.helpTitle,
            AppStrings.helpContent,
          ),
        ),
        IconButton(
          tooltip: AppStrings.notificationsTitle,
          icon: const Icon(
            Icons.notifications_outlined,
            color: Colors.white,
          ),
          onPressed: () => _showInfoDialog(
            context,
            AppStrings.notificationsTitle,
            AppStrings.noNewNotifications,
          ),
        ),
      ],
    );
  }
}
