import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../providers/theme_provider.dart';
import '../../providers/locale_provider.dart';
import '../../widgets/cards/app_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeProvider = context.watch<ThemeProvider>();
    final localeProvider = context.watch<LocaleProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Appearance Section
            _buildSectionTitle(theme, 'Appearance'),
            SizedBox(height: 12.h),
            AppCard.filled(
              child: Column(
                children: [
                  // Dark Mode
                  _buildSwitchTile(
                    theme: theme,
                    icon: Icons.dark_mode_outlined,
                    title: 'Dark Mode',
                    subtitle: 'Enable dark theme',
                    value: themeProvider.isDarkMode,
                    onChanged: (value) => themeProvider.toggleTheme(),
                  ),
                  Divider(height: 1, color: theme.colorScheme.outline),
                  // System Theme
                  _buildSwitchTile(
                    theme: theme,
                    icon: Icons.brightness_auto_outlined,
                    title: 'System Theme',
                    subtitle: 'Follow system theme settings',
                    value: themeProvider.isSystemMode,
                    onChanged: (value) => themeProvider.setSystemTheme(),
                  ),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // Language Section
            _buildSectionTitle(theme, 'Language'),
            SizedBox(height: 12.h),
            AppCard.filled(
              child: Column(
                children: [
                  _buildLanguageTile(
                    theme: theme,
                    title: 'English',
                    isSelected: localeProvider.locale.languageCode == 'en',
                    onTap: () => localeProvider.setEnglish(),
                  ),
                  Divider(height: 1, color: theme.colorScheme.outline),
                  _buildLanguageTile(
                    theme: theme,
                    title: '中文',
                    isSelected: localeProvider.locale.languageCode == 'zh',
                    onTap: () => localeProvider.setChinese(),
                  ),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // Notifications Section
            _buildSectionTitle(theme, 'Notifications'),
            SizedBox(height: 12.h),
            AppCard.filled(
              child: Column(
                children: [
                  _buildSwitchTile(
                    theme: theme,
                    icon: Icons.notifications_outlined,
                    title: 'Push Notifications',
                    subtitle: 'Receive push notifications',
                    value: true,
                    onChanged: (value) {},
                  ),
                  Divider(height: 1, color: theme.colorScheme.outline),
                  _buildSwitchTile(
                    theme: theme,
                    icon: Icons.email_outlined,
                    title: 'Email Notifications',
                    subtitle: 'Receive email updates',
                    value: false,
                    onChanged: (value) {},
                  ),
                  Divider(height: 1, color: theme.colorScheme.outline),
                  _buildSwitchTile(
                    theme: theme,
                    icon: Icons.volume_up_outlined,
                    title: 'Sound',
                    subtitle: 'Play sound for notifications',
                    value: true,
                    onChanged: (value) {},
                  ),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // Privacy Section
            _buildSectionTitle(theme, 'Privacy'),
            SizedBox(height: 12.h),
            AppCard.filled(
              child: Column(
                children: [
                  _buildSwitchTile(
                    theme: theme,
                    icon: Icons.location_on_outlined,
                    title: 'Location Services',
                    subtitle: 'Allow access to location',
                    value: false,
                    onChanged: (value) {},
                  ),
                  Divider(height: 1, color: theme.colorScheme.outline),
                  _buildSwitchTile(
                    theme: theme,
                    icon: Icons.analytics_outlined,
                    title: 'Analytics',
                    subtitle: 'Share usage data to improve app',
                    value: true,
                    onChanged: (value) {},
                  ),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // About Section
            _buildSectionTitle(theme, 'About'),
            SizedBox(height: 12.h),
            AppCard.filled(
              child: Column(
                children: [
                  _buildInfoTile(
                    theme: theme,
                    icon: Icons.info_outline,
                    title: 'Version',
                    value: '1.0.0',
                  ),
                  Divider(height: 1, color: theme.colorScheme.outline),
                  _buildActionTile(
                    theme: theme,
                    icon: Icons.description_outlined,
                    title: 'Terms of Service',
                    onTap: () {},
                  ),
                  Divider(height: 1, color: theme.colorScheme.outline),
                  _buildActionTile(
                    theme: theme,
                    icon: Icons.privacy_tip_outlined,
                    title: 'Privacy Policy',
                    onTap: () {},
                  ),
                ],
              ),
            ),

            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(ThemeData theme, String title) {
    return Text(
      title,
      style: theme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }

  Widget _buildSwitchTile({
    required ThemeData theme,
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40.w,
        height: 40.w,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Icon(
          icon,
          color: AppColors.primary,
          size: 20.w,
        ),
      ),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildLanguageTile({
    required ThemeData theme,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: isSelected
          ? Icon(
              Icons.check_circle,
              color: AppColors.primary,
              size: 24.w,
            )
          : null,
      onTap: onTap,
    );
  }

  Widget _buildInfoTile({
    required ThemeData theme,
    required IconData icon,
    required String title,
    required String value,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40.w,
        height: 40.w,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Icon(
          icon,
          color: AppColors.primary,
          size: 20.w,
        ),
      ),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Text(
        value,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }

  Widget _buildActionTile({
    required ThemeData theme,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40.w,
        height: 40.w,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Icon(
          icon,
          color: AppColors.primary,
          size: 20.w,
        ),
      ),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: theme.colorScheme.onSurfaceVariant,
        size: 16.w,
      ),
      onTap: onTap,
    );
  }
}
