import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../data/portfolio_data.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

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
                l10n.myProjects,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  //fontSize: isDesktop ? screenWidth * 0.022 : screenWidth * 0.03,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          SizedBox(height: isDesktop ? screenWidth * 0.03 : screenWidth * 0.025),
          _buildProjectsGrid(context, l10n, screenWidth),
        ],
      ),
    );
  }

  Widget _buildProjectsGrid(BuildContext context, AppLocalizations l10n, double screenWidth) {
    final isDesktop = screenWidth > 900;
    final isTablet = screenWidth > 600 && screenWidth <= 900;
    int crossAxisCount = isDesktop ? 3 : isTablet ? 2 : 1;

    return AnimationLimiter(
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: screenWidth * 0.015,
          mainAxisSpacing: screenWidth * 0.015,
          childAspectRatio: isDesktop ? 0.8 : 0.9,
        ),
        itemCount: PortfolioData.projects.length,
        itemBuilder: (context, index) {
          final project = PortfolioData.projects[index];
          return AnimationConfiguration.staggeredGrid(
            position: index,
            duration: const Duration(milliseconds: 800),
            columnCount: crossAxisCount,
            child: ScaleAnimation(
              child: FadeInAnimation(
                child: _buildProjectCard(context, project, l10n, screenWidth),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProjectCard(BuildContext context, project, AppLocalizations l10n, double screenWidth) {
    return Container(decoration: ShapeDecoration(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)), color: Theme.of(context).primaryColor.withValues(alpha: 0.1)),
      //elevation: 8,
      //shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      height: MediaQuery.of(context).size.height * 0.90,
      width: MediaQuery.of(context).size.width * 0.30,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          screenWidth > 900 ? SizedBox(height: 0) : SizedBox(height: MediaQuery.of(context).size.height * 0.03),
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
              child: Image.asset(
                project.image,
                width: screenWidth > 900 ? screenWidth * 0.2 : screenWidth * 0.6,
                height: screenWidth > 900 ? MediaQuery.of(context).size.height * 0.2 : MediaQuery.of(context).size.height * 0.6,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                    child: Icon(
                      Icons.folder_open,
                      //size: screenWidth * 0.04,
                      color: Theme.of(context).primaryColor,
                    ),
                  );
                },
              ),
            ),
          ),
          Padding(
            padding: screenWidth > 900 ? EdgeInsets.all(screenWidth * 0.009) : EdgeInsets.only(left: screenWidth * 0.02,top: MediaQuery.of(context).size.height * 0.06,),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth > 900 ? null : screenWidth * 0.03,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                screenWidth > 900 ? SizedBox(height: MediaQuery.of(context).size.height * 0.015) : SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                Text(
                  project.description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: screenWidth > 900 ? null : screenWidth * 0.025,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                screenWidth > 900 ? SizedBox(height: MediaQuery.of(context).size.height * 0.008) : SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                Wrap(
                  spacing: screenWidth > 900 ? screenWidth * 0.005 : screenWidth * 0.004,
                  runSpacing: screenWidth > 900 ? MediaQuery.of(context).size.height * 0.002 : MediaQuery.of(context).size.height * 0.0009,
                  children: project.technologies.map<Widget>((tech) {
                    return Chip(
                      label: Text(
                        tech,
                        style: TextStyle(fontSize: screenWidth > 900 ? null : screenWidth * 0.02),
                      ),
                      backgroundColor: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                      labelStyle: TextStyle(color: Theme.of(context).primaryColor),
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth > 900 ? screenWidth * 0.005 : screenWidth * 0.01,
                        vertical: screenWidth > 900 ? MediaQuery.of(context).size.height * 0.002 : MediaQuery.of(context).size.height * 0.001,
                      ),
                    );
                  }).toList(),
                ),
                // const Spacer(),
                SizedBox(height: screenWidth > 900 ? MediaQuery.of(context).size.height * 0.02 : MediaQuery.of(context).size.height * 0.002),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (project.liveUrl != null)
                      TextButton.icon(
                        onPressed: () => _launchURL(project.liveUrl!),
                        icon: Icon(Icons.visibility, 
                        size: screenWidth > 900 ? null : screenWidth * 0.03
                        ),
                        label: Text(
                          l10n.viewProject,
                          style: TextStyle(fontSize: screenWidth > 900 ? null : screenWidth * 0.03),
                        ),
                      ),
                    if (project.githubUrl != null)
                      TextButton.icon(
                        onPressed: () => _launchURL(project.githubUrl!),
                        icon: Icon(Icons.code, 
                        size: screenWidth > 900 ? null : screenWidth * 0.03
                        ),
                        label: Text(
                          l10n.sourceCode,
                          style: TextStyle(fontSize: screenWidth > 900 ? null : screenWidth * 0.03),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      print('Could not launch $url');
    }
  }
}