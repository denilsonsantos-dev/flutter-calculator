import 'package:flutter/material.dart';

/// Theme Switcher Button: Circular button to toggle between light and dark themes
class ThemeSwitcher extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onToggle;

  const ThemeSwitcher({
    super.key,
    required this.isDarkMode,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: CircleAvatar(
        radius: 18,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        child: IconButton(
          icon: Icon(
            isDarkMode ? Icons.light_mode : Icons.dark_mode,
            color: Colors.white,
          ),
          onPressed: onToggle,
          tooltip: isDarkMode ? 'Mudar para tema claro' : 'Mudar para tema escuro',
        ),
      ),
    );
  }
}

