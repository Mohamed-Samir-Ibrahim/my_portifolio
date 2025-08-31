import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../providers/theme_provider.dart';
import '../providers/locale_provider.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/hero_section.dart';
import '../widgets/about_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/footer_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final isDesktop = screenWidth > 900; // Equivalent to TABLET breakpoint

    return Scaffold(
      appBar: CustomAppBar(
        onNavigate: _scrollToSection,
        homeKey: _homeKey,
        aboutKey: _aboutKey,
        skillsKey: _skillsKey,
        projectsKey: _projectsKey,
        contactKey: _contactKey,
      ),
      drawer: isDesktop ? null : _buildDrawer(context, screenWidth),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            HeroSection(key: _homeKey, contactKey: _contactKey,),
            AboutSection(key: _aboutKey),
            SkillsSection(key: _skillsKey),
            ProjectsSection(key: _projectsKey),
            ContactSection(key: _contactKey),
            const FooterWidget(),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context, double screenWidth) {
    final l10n = AppLocalizations.of(context)!;

    return Consumer<LocaleProvider>(
      builder: (context, localeProvider, child) {
        return Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Theme.of(context).primaryColor,
                      Theme.of(context).primaryColor.withValues(alpha: 0.7),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CircleAvatar(
                      radius: screenWidth * 0.08,
                      backgroundImage: const AssetImage('assets/images/profile.jpg',),
                      // child: Icon(Icons.person, 
                      // //size: screenWidth * 0.05
                      // ),
                    ),
                    SizedBox(height: screenWidth * 0.015),
                    Text(
                      l10n.name,
                      style: TextStyle(
                        color: Colors.white,
                        //fontSize: screenWidth * 0.03,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      l10n.profession1,
                      style: TextStyle(
                        color: Colors.white70,
                        //fontSize: screenWidth * 0.025,
                      ),
                    ),
                  ],
                ),
              ),
              _buildDrawerItem(l10n.home, Icons.home, () => _scrollToSection(_homeKey), screenWidth),
              _buildDrawerItem(l10n.about, Icons.person, () => _scrollToSection(_aboutKey), screenWidth),
              _buildDrawerItem(l10n.skills, Icons.code, () => _scrollToSection(_skillsKey), screenWidth),
              _buildDrawerItem(l10n.projects, Icons.work, () => _scrollToSection(_projectsKey), screenWidth),
              _buildDrawerItem(l10n.contact, Icons.contact_mail, () => _scrollToSection(_contactKey), screenWidth),
              const Divider(),
              Consumer<ThemeProvider>(
                builder: (context, themeProvider, child) {
                  return SwitchListTile(
                    title: Text(
                      themeProvider.isDarkMode ? l10n.lightMode : l10n.darkMode,
                      //style: TextStyle(fontSize: screenWidth * 0.025),
                    ),
                    value: themeProvider.isDarkMode,
                    onChanged: (_) => themeProvider.toggleTheme(),
                    secondary: Icon(
                      themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                      //size: screenWidth * 0.03,
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.language, 
                //size: screenWidth * 0.03
                ),
                title: Text(
                  l10n.language,
                  //style: TextStyle(fontSize: screenWidth * 0.025),
                ),
                trailing: DropdownButton<String>(
                  value: localeProvider.locale.languageCode,
                  underline: const SizedBox(),
                  items: [
                    DropdownMenuItem(
                      value: 'en',
                      child: Text(
                        'English',
                        //style: TextStyle(fontSize: screenWidth * 0.025),
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'ar',
                      child: Text(
                        'العربية',
                        //style: TextStyle(fontSize: screenWidth * 0.025),
                      ),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      localeProvider.setLocale(Locale(value));
                    }
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDrawerItem(String title, IconData icon, VoidCallback onTap, double screenWidth) {
    return ListTile(
      leading: Icon(icon, 
      //size: screenWidth * 0.03
      ),
      title: Text(
        title,
        //style: TextStyle(fontSize: screenWidth * 0.025),
      ),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }
}