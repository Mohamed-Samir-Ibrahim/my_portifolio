import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../data/portfolio_data.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final isDesktop = screenWidth > 900; // Equivalent to TABLET breakpoint
    final isMobile = screenWidth <= 600; // Equivalent to MOBILE breakpoint

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? screenWidth * 0.05 : screenWidth * 0.04,
        horizontal: isDesktop ? screenWidth * 0.05 : isMobile ? screenWidth * 0.04 : screenWidth * 0.05,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimationConfiguration.synchronized(
            duration: const Duration(milliseconds: 800),
            child: FadeInAnimation(
              duration: const Duration(milliseconds: 800),
              child: Text(
                l10n.mySkills,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  //fontSize: isDesktop ? screenWidth * 0.022 : screenWidth * 0.03,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          SizedBox(height: isDesktop ? screenWidth * 0.03 : screenWidth * 0.025),
          _buildSkillsGrid(context, screenWidth),
        ],
      ),
    );
  }

  Widget _buildSkillsGrid(BuildContext context, double screenWidth) {
    final isDesktop = screenWidth > 900;
    final isTablet = screenWidth > 600 && screenWidth <= 900;
    int crossAxisCount = isDesktop ? 4 : isTablet ? 3 : 2;

    // Group skills by category (optional, for better organization)
    final Map<String, List<Map<String, dynamic>>> categorizedSkills = {};
    for (var skill in PortfolioData.skills) {
      if (!categorizedSkills.containsKey(skill.category)) {
        categorizedSkills[skill.category] = [];
      }
      categorizedSkills[skill.category]!.add({
        'name': skill.name,
        'icon': skill.icon,
        'percentage': skill.percentage,
      });
    }

    return Column(
      children: categorizedSkills.entries.map((entry) {
        String category = entry.key;
        List<Map<String, dynamic>> skillsList = entry.value;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: screenWidth * 0.01),
              child: Text(
                category,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                  //fontSize: screenWidth * 0.015,
                ),
              ),
            ),
            AnimationLimiter(
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: screenWidth * 0.01,
                  mainAxisSpacing: screenWidth * 0.01,
                  childAspectRatio: isDesktop ? 1.5 : 1.2,
                ),
                itemCount: skillsList.length,
                itemBuilder: (context, index) {
                  final skill = skillsList[index];
                  return AnimationConfiguration.staggeredGrid(
                    position: index,
                    duration: const Duration(milliseconds: 800),
                    columnCount: crossAxisCount,
                    child: ScaleAnimation(
                      child: FadeInAnimation(
                        child: _buildSkillCard(
                          context,
                          skill['name']!,
                          skill['icon']!,
                          skill['percentage']!,
                          screenWidth,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: screenWidth * 0.02),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildSkillCard(BuildContext context, String name, String icon, double percentage, double screenWidth) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.01),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _getSkillIcon(icon, context, screenWidth),
            SizedBox(height: screenWidth * 0.008),
            Text(
              name,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                //fontSize: screenWidth * 0.012,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: screenWidth * 0.005),
            LinearProgressIndicator(
              value: percentage / 100,
              backgroundColor: Colors.grey[300],
              color: Theme.of(context).primaryColor,
              minHeight: screenWidth * 0.005,
              borderRadius: BorderRadius.circular(5),
            ),
            SizedBox(height: screenWidth * 0.003),
            Text(
              '${percentage.toInt()}%',
              // style: Theme.of(context).textTheme.bodySmall?.copyWith(
              //   //fontSize: screenWidth * 0.01,
              // ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getSkillIcon(String iconName, BuildContext context, double screenWidth) {
    IconData iconData;
    switch (iconName.toLowerCase()) {
      case 'flutter':
        iconData = Icons.flutter_dash;
        break;
      case 'dart':
        iconData = Icons.code; // Or find a more specific Dart icon
        break;
      case 'firebase':
        iconData = Icons.cloud;
        break;
      case 'api':
        iconData = Icons.api;
        break;
      case 'git':
        iconData = Icons.data_usage; // Or a Git-specific icon if you have font_awesome
        break;
      case 'javascript':
        iconData = Icons.web;
        break;
      case 'nodejs':
        iconData = Icons.device_hub;
        break;
      case 'mongodb':
        iconData = Icons.storage;
        break;
      case 'sqlite':
        iconData = Icons.storage;
        break;
      case 'design':
        iconData = Icons.palette;
        break;
      default:
        iconData = Icons.star;
    }
    return Icon(
      iconData,
      //size: screenWidth * 0.025,
      color: Theme.of(context).primaryColor,
    );
  }
}