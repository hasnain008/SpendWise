import 'package:flutter/material.dart';

import '../utils/theme.dart';

class ProfileScreen extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const ProfileScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
        children: [
          Text(
            'Profile',
            style: TextStyle(
              color: appTextPrimary(context),
              fontSize: 26,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: appCardColor(context),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: appDividerColor(context)),
            ),
            child: Row(
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: kPrimaryColor.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child:
                      const Icon(Icons.person_rounded, color: kPrimaryColor, size: 30),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hasnain Khan',
                      style: TextStyle(
                        color: appTextPrimary(context),
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'hasnain@example.com',
                      style: TextStyle(color: appTextSecondary(context), fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const _ProfileItem(
            icon: Icons.info_outline_rounded,
            title: 'App Version',
            value: '1.0.0',
          ),
          const _ProfileItem(
            icon: Icons.security_rounded,
            title: 'Data Storage',
            value: 'Local Only',
          ),
          _ThemeItem(isDarkMode: isDarkMode, onThemeChanged: onThemeChanged),
        ],
      ),
    );
  }
}

class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _ProfileItem({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: appCardColor(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: appDividerColor(context)),
      ),
      child: Row(
        children: [
          Icon(icon, color: kPrimaryLight),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: appTextPrimary(context),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(color: appTextSecondary(context), fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _ThemeItem extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const _ThemeItem({required this.isDarkMode, required this.onThemeChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: appCardColor(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: appDividerColor(context)),
      ),
      child: Row(
        children: [
          const Icon(Icons.palette_outlined, color: kPrimaryLight),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Theme',
              style: TextStyle(
                color: appTextPrimary(context),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Switch(
            value: isDarkMode,
            onChanged: onThemeChanged,
          ),
        ],
      ),
    );
  }
}
