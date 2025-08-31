import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../data/portfolio_data.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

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
      alignment: Alignment.center,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimationConfiguration.synchronized(
            duration: const Duration(milliseconds: 800),
            child: FadeInAnimation(
              duration: const Duration(milliseconds: 800),
              child: Text(
                l10n.aboutMe,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  //fontSize: isDesktop ? screenWidth * 0.022 : screenWidth * 0.03,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          SizedBox(height: isDesktop ? screenWidth * 0.03 : screenWidth * 0.025),
          isDesktop ? _buildDesktopLayout(context, l10n, screenWidth) : _buildMobileLayout(context, l10n, screenWidth),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context, AppLocalizations l10n, double screenWidth) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: AnimationConfiguration.synchronized(
            duration: const Duration(milliseconds: 800),
            child: FadeInAnimation(
              duration: const Duration(milliseconds: 800),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.aboutDescription,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      //fontSize: screenWidth * 0.01,
                      height: 1.6,
                    ),
                  ),
                  SizedBox(height: screenWidth * 0.015),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildInfoColumn(
                        context,
                        l10n.yearsExperience,
                        PortfolioData.personalInfo['yearsExperience'].toString(),
                        Icons.calendar_today,
                        screenWidth,
                      ),
                      _buildInfoColumn(
                        context,
                        l10n.projectsCompleted,
                        PortfolioData.personalInfo['projectsCompleted'].toString(),
                        Icons.check_circle_outline,
                        screenWidth,
                      ),
                      _buildInfoColumn(
                        context,
                        l10n.happyClients,
                        PortfolioData.personalInfo['happyClients'].toString(),
                        Icons.sentiment_satisfied_alt,
                        screenWidth,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: screenWidth * 0.025),
        Expanded(
          flex: 1,
          child: AnimationConfiguration.synchronized(
            duration: const Duration(milliseconds: 800),
            child: FadeInAnimation(
              duration: const Duration(milliseconds: 800),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  'assets/images/about_me.jpg',
                  fit: BoxFit.cover,
                  height: screenWidth * 0.2,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: screenWidth * 0.2,
                      color: Theme.of(context).primaryColor.withValues(alpha: (0.1)),
                      child: Icon(
                        Icons.person,
                        size: screenWidth * 0.04,
                        color: Theme.of(context).primaryColor,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context, AppLocalizations l10n, double screenWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AnimationConfiguration.synchronized(
          duration: const Duration(milliseconds: 800),
          child: FadeInAnimation(
            duration: const Duration(milliseconds: 800),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                'assets/images/about_me.jpg',
                height: screenWidth * 0.5,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: screenWidth * 0.5,
                    width: double.infinity,
                    color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                    child: Icon(
                      Icons.person,
                      size: screenWidth * 0.15,
                      color: Theme.of(context).primaryColor,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        SizedBox(height: screenWidth * 0.06),
        AnimationConfiguration.synchronized(
          duration: const Duration(milliseconds: 800),
          child: FadeInAnimation(
            duration: const Duration(milliseconds: 800),
            child: Text(
              l10n.aboutDescription,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                //fontSize: screenWidth * 0.035,
                height: 1.6,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        SizedBox(height: screenWidth * 0.06),
        Column(
          children: [
            _buildInfoColumn(
              context,
              l10n.yearsExperience,
              PortfolioData.personalInfo['yearsExperience'].toString(),
              Icons.calendar_today,
              screenWidth,
            ),
            SizedBox(height: screenWidth * 0.04),
            _buildInfoColumn(
              context,
              l10n.projectsCompleted,
              PortfolioData.personalInfo['projectsCompleted'].toString(),
              Icons.check_circle_outline,
              screenWidth,
            ),
            SizedBox(height: screenWidth * 0.04),
            _buildInfoColumn(
              context,
              l10n.happyClients,
              PortfolioData.personalInfo['happyClients'].toString(),
              Icons.sentiment_satisfied_alt,
              screenWidth,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoColumn(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    double screenWidth,
  ) {
    return Column(
      children: [
        Icon(
          icon,
          //size: screenWidth * 0.035,
          color: Theme.of(context).primaryColor,
        ),
        SizedBox(height: screenWidth * 0.015),
        Text(
          value,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            //fontSize: screenWidth * 0.025,
            color: Theme.of(context).primaryColor,
          ),
        ),
        SizedBox(height: screenWidth * 0.01),
        Text(
          title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            //fontSize: screenWidth * 0.015,
          ),
        ),
      ],
    );
  }
}