// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// class NavBar extends StatelessWidget implements PreferredSizeWidget {
//   final AppLocalizations localizations;

//   const NavBar({super.key, required this.localizations});

//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<AppProvider>(context);
//     final isDark = provider.themeMode == ThemeMode.dark;
//     final isArabic = provider.locale.languageCode == 'ar';

//     return AppBar(
//       title: Text(localizations.appTitle),
//       actions: [
//         IconButton(
//           icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
//           tooltip: localizations.themeToggle,
//           onPressed: () => provider.toggleTheme(!isDark),
//         ),
//         TextButton(
//           onPressed: () => provider.toggleLanguage(!isArabic),
//           child: Text(localizations.languageToggle),
//         ),
//       ],
//     );
//   }

//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }