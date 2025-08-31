import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../providers/locale_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Function(GlobalKey) onNavigate;
  final GlobalKey homeKey;
  final GlobalKey aboutKey;
  final GlobalKey skillsKey;
  final GlobalKey projectsKey;
  final GlobalKey contactKey;

  const CustomAppBar({
    super.key,
    required this.onNavigate,
    required this.homeKey,
    required this.aboutKey,
    required this.skillsKey,
    required this.projectsKey,
    required this.contactKey,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final isDesktop = screenWidth > 900; // Equivalent to TABLET breakpoint

    return AppBar(
      title: Text(
        l10n.appTitle,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          //fontSize: screenWidth * 0.015, // Responsive font size
        ),
      ),
      actions: [
        if (isDesktop) ...[
          _buildNavButton(l10n.home, () => onNavigate(homeKey), screenWidth),
          _buildNavButton(l10n.about, () => onNavigate(aboutKey), screenWidth),
          _buildNavButton(l10n.skills, () => onNavigate(skillsKey), screenWidth),
          _buildNavButton(l10n.projects, () => onNavigate(projectsKey), screenWidth),
          _buildNavButton(l10n.contact, () => onNavigate(contactKey), screenWidth),
          SizedBox(width: screenWidth * 0.01),
        ],
        isDesktop ? Consumer<ThemeProvider>(
          builder: (context, themeProvider, child) {
            return IconButton(
              icon: Icon(
                themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                //size: screenWidth * 0.015, // Responsive icon size
              ),
              onPressed: themeProvider.toggleTheme,
              tooltip: themeProvider.isDarkMode ? l10n.lightMode : l10n.darkMode,
            );
          },
        ) : Container(color: Colors.transparent,),
        isDesktop ? Consumer<LocaleProvider>(
          builder: (context, localeProvider, child) {
            return PopupMenuButton<String>(
              icon: Icon(
                Icons.language,
                //size: screenWidth * 0.015, // Responsive icon size
              ),
              tooltip: l10n.language,
              onSelected: (value) {
                localeProvider.setLocale(Locale(value));
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'en',
                  child: Row(
                    children: [
                      Text(
                        '🇺🇸',
                        //style: TextStyle(fontSize: screenWidth * 0.015),
                      ),
                      SizedBox(width: screenWidth * 0.005),
                      Text(
                        'English',
                        //style: TextStyle(fontSize: screenWidth * 0.012),
                      ),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'ar',
                  child: Row(
                    children: [
                      Text(
                        '🇪🇬',
                        //style: TextStyle(fontSize: screenWidth * 0.015),
                      ),
                      SizedBox(width: screenWidth * 0.005),
                      Text(
                        'العربية',
                        //style: TextStyle(fontSize: screenWidth * 0.012),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ) : Container(color: Colors.transparent,),
        SizedBox(width: screenWidth * 0.008),
      ],
    );
  }

  Widget _buildNavButton(String text, VoidCallback onPressed, double screenWidth) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          //fontSize: screenWidth * 0.012, // Responsive font size
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}