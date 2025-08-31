import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../data/portfolio_data.dart';
class HeroSection extends StatefulWidget {
  const HeroSection({super.key, required this.contactKey});
  final GlobalKey contactKey;

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final isDesktop = screenWidth > 900; // Equivalent to TABLET breakpoint
    final isMobile = screenWidth <= 600; // Equivalent to MOBILE breakpoint
    return Container(
      height: isDesktop ? mediaQuery.size.height * 0.9 : mediaQuery.size.height * 0.7,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).primaryColor.withValues(alpha: 0.1),
            Theme.of(context).primaryColor.withValues(alpha: 0.05),
          ],
        ),
      ),
      child: AnimationLimiter(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? screenWidth * 0.05 : isMobile ? screenWidth * 0.04 : screenWidth * 0.05,
            vertical: screenWidth * 0.025,
          ),
          child: isDesktop ? _buildDesktopLayout(context, l10n, screenWidth) : _buildMobileLayout(context, l10n, screenWidth),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context, AppLocalizations l10n, double screenWidth) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: _buildContent(context, l10n, true, screenWidth),
        ),
        SizedBox(width: screenWidth * 0.025),
        Expanded(
          child: _buildProfileImage(context, screenWidth),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context, AppLocalizations l10n, double screenWidth) {
    return Column(
      children: [
        SizedBox(height: screenWidth * 0.09),
        _buildContent(context, l10n, false, screenWidth),
        SizedBox(height: screenWidth * 0.2),
        SizedBox(
          height: screenWidth * 0.5, // Responsive image height
          child: _buildProfileImage(context, screenWidth),
        ),
      ],
    );
  }

  Widget _buildContent(BuildContext context, AppLocalizations l10n, bool isDesktop, double screenWidth) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: AnimationConfiguration.toStaggeredList(
        duration: const Duration(milliseconds: 800),
        childAnimationBuilder: (widget) => SlideAnimation(
          horizontalOffset: -50.0,
          child: FadeInAnimation(child: widget),
        ),
        children: [
          Text(
            l10n.hello,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontSize: isDesktop ? null : screenWidth * 0.04,
                ),
          ),
          SizedBox(height: screenWidth * 0.005),
          Text(
            l10n.name,
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: isDesktop ? screenWidth * 0.03 : screenWidth * 0.06,
                  fontWeight: FontWeight.bold,
                ),
          ),
          SizedBox(height: screenWidth * 0.01),
          SizedBox(
            height: screenWidth * 0.04,
            child: AnimatedTextKit(
              animatedTexts: [
                TypewriterAnimatedText(
                  l10n.profession1,
                   textStyle: TextStyle(
                    fontSize: isDesktop ? screenWidth * 0.015 : screenWidth * 0.03,
                    fontWeight: FontWeight.w500,
                     color: Theme.of(context).primaryColor,
                   ),
                  speed: const Duration(milliseconds: 100),
                ),
                TypewriterAnimatedText(
                  l10n.profession2,
                  textStyle: TextStyle(
                    fontSize: isDesktop ? screenWidth * 0.015 : screenWidth * 0.03,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).primaryColor,
                  ),
                  speed: const Duration(milliseconds: 100),
                ),
                // TypewriterAnimatedText(
                //   l10n.profession3,
                //   textStyle: TextStyle(
                //     fontSize: isDesktop ? screenWidth * 0.015 : screenWidth * 0.02,
                //     fontWeight: FontWeight.w500,
                //     color: Theme.of(context).primaryColor,
                //   ),
                //   speed: const Duration(milliseconds: 100),
                // ),
              ],
              repeatForever: true,
              pause: const Duration(milliseconds: 1000),
            ),
          ),
          SizedBox(height: screenWidth * 0.001),
          Text(
            l10n.heroDescription,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: isDesktop ? screenWidth * 0.012 : screenWidth * 0.025,
                  height: 1.6,
                ),
          ),
          SizedBox(height: screenWidth * 0.02),
          Wrap(
            spacing: screenWidth * 0.015,
            runSpacing: screenWidth * 0.01,
            children: [
              ElevatedButton.icon(
                onPressed: () => _downloadCV(),
                icon: Icon(Icons.download, 
                size: isDesktop ? null : screenWidth * 0.03
                ),
                label: Text(
                  l10n.downloadCV,
                  style: isDesktop ? null : TextStyle(fontSize: screenWidth * 0.02),
                ),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: isDesktop ? screenWidth * 0.01 : screenWidth * 0.02,
                    vertical: isDesktop ? MediaQuery.of(context).size.height * 0.009 : MediaQuery.of(context).size.height * 0.015,
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () {
                  _scrollToContact(context);
                },
                icon: Icon(Icons.contact_mail, 
                size: isDesktop ? null : screenWidth * 0.03
                ),
                label: Text(
                  l10n.contactMe,
                  style: isDesktop ? null : TextStyle(fontSize: screenWidth * 0.02),
                ),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: isDesktop ? screenWidth * 0.01 : screenWidth * 0.02,
                    vertical: isDesktop ? MediaQuery.of(context).size.height * 0.009 : MediaQuery.of(context).size.height * 0.015,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.015),
          _buildSocialLinks(context, screenWidth),
        ],
      ),
    );
  }

  Widget _buildProfileImage(BuildContext context, double screenWidth) {
    return AnimationConfiguration.staggeredList(
      position: 1,
      duration: const Duration(milliseconds: 800),
      child: SlideAnimation(
        horizontalOffset: 50.0,
        child: FadeInAnimation(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.3),
                  blurRadius: screenWidth * 0.01,
                  offset: Offset(0, screenWidth * 0.005),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                'assets/images/profile.jpg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.person,
                      //size: screenWidth * 0.06,
                      color: Theme.of(context).primaryColor,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _scrollToContact(BuildContext context) async {
    // Add a slight delay to ensure the widget tree is fully rendered
    await Future.delayed(const Duration(milliseconds: 100));
    final contextKey = widget.contactKey.currentContext;
    if (contextKey != null) {
      Scrollable.ensureVisible(
        contextKey,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('AppLocalizations.of(context)!.contactNavigationError')),
      );
    }
  }

  Widget _buildSocialLinks(BuildContext context, double screenWidth) {
    return Row(
      children: [
        _buildSocialIcon(context, Icons.email, () => _openEmail(), screenWidth),
        SizedBox(width: screenWidth * 0.01),
        _buildSocialIcon(context, Icons.phone, () => _openPhone(), screenWidth),
        SizedBox(width: screenWidth * 0.01),
        _buildSocialIcon(context, Icons.code, () => _openGithub(), screenWidth),
        SizedBox(width: screenWidth * 0.01),
        _buildSocialIcon(context, Icons.work, () => _openLinkedIn(), screenWidth),
      ],
    );
  }

  Widget _buildSocialIcon(BuildContext context, IconData icon, VoidCallback onTap, double screenWidth) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(25),
      child: Container(
        padding: EdgeInsets.all(screenWidth * 0.008),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
        ),
        child: Icon(icon, 
        size: screenWidth > 900 ? null : screenWidth * 0.04
        ),
      ),
    );
  }

  void _downloadCV() async {
    // Implement CV download functionality
    const url = 'https://drive.google.com/file/d/1_yAyGouWWHHxnm0iPp-wYAfhtVhlbEqa/view?usp=drive_link';
    final Uri uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _openEmail() async {
  const yourEmail = 'mohamed.samir.ibrahim98@gmail.com'; // Update with your email

  // Try to launch the Gmail app
  final gmailAppUri = Uri.parse('googlegmail:///co?to=${Uri.encodeComponent(yourEmail)}');
  print('Attempting to launch Gmail app: $gmailAppUri');

  try {
    if (await canLaunchUrl(gmailAppUri)) {
      await launchUrl(gmailAppUri, mode: LaunchMode.externalApplication);
      return; // Exit if the Gmail app was launched successfully
    } else {
      print('Cannot launch Gmail app, falling back to Gmail web.');
    }
  } catch (e) {
    print('Gmail app launch failed: $e');
  }

  // Fallback to Gmail web client
  final gmailWebUri = Uri.parse(
    'https://mail.google.com/mail/u/0/?view=cm&fs=1&to=${Uri.encodeComponent(yourEmail)}',
  );
  print('Falling back to Gmail web: $gmailWebUri');

  try {
    if (await canLaunchUrl(gmailWebUri)) {
      await launchUrl(gmailWebUri, mode: LaunchMode.externalApplication);
    } else {
      print('Cannot launch Gmail web URL, falling back to generic email client.');
      // Additional fallback to a generic email client
      final genericEmailUri = Uri.parse('https://outlook.live.com/mail/0/compose?to=${Uri.encodeComponent(yourEmail)}');
      print('Attempting generic fallback: $genericEmailUri');
      if (await canLaunchUrl(genericEmailUri)) {
        await launchUrl(genericEmailUri, mode: LaunchMode.externalApplication);
      } else {
        print('Cannot launch generic email URL');
      }
    }
  } catch (e) {
    print('Gmail web launch failed: $e');
  }
}


  void _openPhone() async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: PortfolioData.socialLinks['phone'],
    );
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    }
  }

  void _openGithub() async {
    final Uri githubUri = Uri.parse(PortfolioData.socialLinks['github']!);
    if (await canLaunchUrl(githubUri)) {
      await launchUrl(githubUri);
    }
  }

  void _openLinkedIn() async {
    final Uri linkedinUri = Uri.parse(PortfolioData.socialLinks['linkedin']!);
    if (await canLaunchUrl(linkedinUri)) {
      await launchUrl(linkedinUri);
    }
  }
}