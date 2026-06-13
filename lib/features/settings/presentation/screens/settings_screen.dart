import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Settings',
      body: Consumer<SettingsProvider>(
        builder: (context, settings, _) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSection('Appearance'),
              _buildThemeSelector(settings),
              const Divider(color: AppColors.surfaceLight),
              _buildSection('Notifications'),
              _buildSwitchTile(
                icon: Icons.notifications_outlined,
                title: 'Goal Alerts',
                subtitle: 'Get notified when a goal is scored',
                value: settings.goalNotificationsEnabled,
                onChanged: (_) => settings.toggleGoalNotifications(),
              ),
              _buildSwitchTile(
                icon: Icons.access_time,
                title: 'Match Reminders',
                subtitle: '15 minutes before kickoff',
                value: settings.matchRemindersEnabled,
                onChanged: (_) => settings.toggleMatchReminders(),
              ),
              const Divider(color: AppColors.surfaceLight),
              _buildSection('Streaming'),
              _buildQualitySelector(settings),
              const Divider(color: AppColors.surfaceLight),
              _buildSection('About'),
              _buildInfoTile(
                icon: Icons.info_outline,
                title: 'App Version',
                value: '1.0.0',
              ),
              _buildInfoTile(
                icon: Icons.code,
                title: 'Built with',
                value: 'Flutter + Provider',
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  AppStrings.tagline,
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSection(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 16, 4, 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildThemeSelector(SettingsProvider settings) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Text(
            'Theme',
            style: TextStyle(color: AppColors.textPrimary, fontSize: 15),
          ),
        ),
        Row(
          children: [
            _ThemeOption(
              label: 'Auto',
              icon: Icons.brightness_auto,
              isSelected: settings.themeMode == ThemeMode.system,
              onTap: () => settings.setThemeMode(ThemeMode.system),
            ),
            const SizedBox(width: 8),
            _ThemeOption(
              label: 'Light',
              icon: Icons.light_mode,
              isSelected: settings.themeMode == ThemeMode.light,
              onTap: () => settings.setThemeMode(ThemeMode.light),
            ),
            const SizedBox(width: 8),
            _ThemeOption(
              label: 'Dark',
              icon: Icons.dark_mode,
              isSelected: settings.themeMode == ThemeMode.dark,
              onTap: () => settings.setThemeMode(ThemeMode.dark),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textSecondary),
      title: Text(title, style: const TextStyle(color: AppColors.textPrimary)),
      subtitle: Text(subtitle, style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.primary,
      ),
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _buildQualitySelector(SettingsProvider settings) {
    final qualities = ['480p', '720p', '1080p'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Text(
            'Preferred Stream Quality',
            style: TextStyle(color: AppColors.textPrimary, fontSize: 15),
          ),
        ),
        Wrap(
          spacing: 8,
          children: qualities.map((q) => ChoiceChip(
            label: Text(q),
            selected: settings.preferredQuality == q,
            onSelected: (_) => settings.setQuality(q),
            selectedColor: AppColors.primary,
            backgroundColor: AppColors.surface,
            labelStyle: TextStyle(
              color: settings.preferredQuality == q ? Colors.white : AppColors.textSecondary,
            ),
          )).toList(),
        ),
      ],
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textSecondary),
      title: Text(title, style: const TextStyle(color: AppColors.textPrimary)),
      trailing: Text(
        value,
        style: const TextStyle(color: AppColors.textMuted, fontSize: 14),
      ),
      contentPadding: EdgeInsets.zero,
    );
  }
}

class _ThemeOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ThemeOption({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: isSelected ? Colors.white : AppColors.textMuted),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.textSecondary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
