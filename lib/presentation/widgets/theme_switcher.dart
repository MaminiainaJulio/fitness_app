import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/theme_provider.dart';

class ThemeSwitcher extends StatelessWidget {
  const ThemeSwitcher({super.key, this.showLabel = true, this.isIconButton = false});

  final bool showLabel;
  final bool isIconButton;

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        if (isIconButton) {
          return IconButton(
            icon: Icon(themeProvider.getThemeIcon()),
            tooltip: 'Changer le thème',
            onPressed: themeProvider.toggleTheme,
          );
        }

        return ListTile(
          leading: Icon(themeProvider.getThemeIcon()),
          title: showLabel ? const Text('Changer le thème') : null,
          trailing: Switch(
            value: themeProvider.isDarkMode,
            onChanged: (_) => themeProvider.toggleTheme(),
          ),
          onTap: themeProvider.toggleTheme,
        );
      },
    );
  }
}
