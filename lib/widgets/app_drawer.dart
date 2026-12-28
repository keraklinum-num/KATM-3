import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/strings.dart';
import '../theme.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void _showMessage(BuildContext context, String title, String content) {
    Navigator.of(context).pop();
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text(AppStrings.close),
          ),
        ],
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    Navigator.of(context).pop();
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(AppStrings.logoutConfirmTitle),
        content: const Text(AppStrings.logoutConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.scoreBad,
              minimumSize: const Size(100, 42),
            ),
            onPressed: () {
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text(AppStrings.logoutDone)),
              );
            },
            child: const Text(AppStrings.menuLogout),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.card,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 52, 20, 22),
            decoration: const BoxDecoration(
              color: AppColors.primary,
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.white,
                  child: ClipOval(
                    child: Padding(
                      padding: EdgeInsets.all(3),
                      child: Image.asset(
                        'assets/images/katm_logo.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.mockUserName,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        AppStrings.mockUserPhone,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _DrawerTile(
                  icon: Icons.settings_outlined,
                  title: AppStrings.menuSettings,
                  onTap: () => _showMessage(
                    context,
                    AppStrings.menuSettings,
                    "Til: O'zbek (lotin)\nBildirishnomalar: Yoqilgan\n(Demo sozlamalar)",
                  ),
                ),
                _DrawerTile(
                  icon: Icons.security_outlined,
                  title: AppStrings.menuSecurity,
                  onTap: () => _showMessage(
                    context,
                    AppStrings.menuSecurity,
                    "PIN-kod va biometrik himoya bu demo versiyada namuna sifatida ko'rsatilgan.",
                  ),
                ),
                _DrawerTile(
                  icon: Icons.support_agent_rounded,
                  title: AppStrings.menuSupport,
                  onTap: () => _showMessage(
                    context,
                    AppStrings.menuSupport,
                    "Demo aloqa markazi:\n+998 71 000 00 00\nsupport@example.com",
                  ),
                ),
                _DrawerTile(
                  icon: Icons.location_on_outlined,
                  title: AppStrings.menuAddress,
                  onTap: () {
                    Navigator.of(context).pop();
                    context.push('/branches');
                  },
                ),
                _DrawerTile(
                  icon: Icons.share_outlined,
                  title: AppStrings.menuShare,
                  onTap: () {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text(AppStrings.shareDone)),
                    );
                  },
                ),
                _DrawerTile(
                  icon: Icons.description_outlined,
                  title: AppStrings.menuAgreement,
                  onTap: () => _showMessage(
                    context,
                    AppStrings.menuAgreement,
                    AppStrings.demoNotice,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(
              Icons.logout_rounded,
              color: AppColors.scoreBad,
            ),
            title: const Text(
              AppStrings.menuLogout,
              style: TextStyle(
                color: AppColors.scoreBad,
                fontWeight: FontWeight.w600,
              ),
            ),
            onTap: () => _confirmLogout(context),
          ),
          const Padding(
            padding: EdgeInsets.only(bottom: 18, top: 4),
            child: Text(
              AppStrings.appVersion,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _DrawerTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: AppColors.textSecondary,
        size: 20,
      ),
      onTap: onTap,
    );
  }
}
