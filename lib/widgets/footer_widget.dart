import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart'; // Import for social icons
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../data/portfolio_data.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final isDesktop = screenWidth > 900; // Equivalent to TABLET breakpoint

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? screenWidth * 0.025 : screenWidth * 0.03,
        horizontal: isDesktop ? screenWidth * 0.05 : screenWidth * 0.04,
      ),
      color: Theme.of(context).cardColor,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                l10n.appTitle,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                  fontSize: screenWidth > 900 ? null : screenWidth * 0.033, // Responsive font size
                ),
              ),
              if (isDesktop) _buildSocialLinks(context, screenWidth),
            ],
          ),
          if (!isDesktop) ...[
            SizedBox(height: screenWidth * 0.015),
            _buildSocialLinks(context, screenWidth),
          ],
          SizedBox(height: screenWidth * 0.015),
          Divider(
            color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.2),
          ),
          SizedBox(height: screenWidth * 0.01),
          Text(
            '© ${DateTime.now().year} ${l10n.appTitle}. ${l10n.allRightsReserved}.',
            style: isDesktop ? Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: screenWidth * 0.01, // Responsive font size
                ): null,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: screenWidth * 0.005),
          Text(
            '${l10n.builtWith} Flutter',
            style: isDesktop ? Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: screenWidth * 0.01, // Responsive font size
                ): null,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSocialLinks(BuildContext context, double screenWidth) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialIcon(context, FontAwesomeIcons.github, PortfolioData.socialLinks['github']!, screenWidth),
        screenWidth > 900 ? SizedBox(width: screenWidth * 0.015) : SizedBox(width: screenWidth * 0.03),
        _buildSocialIcon(context, FontAwesomeIcons.linkedinIn, PortfolioData.socialLinks['linkedin']!, screenWidth),
        screenWidth > 900 ? SizedBox(width: screenWidth * 0.015) : SizedBox(width: screenWidth * 0.03),
        _buildSocialIcon(context, FontAwesomeIcons.twitter, PortfolioData.socialLinks['twitter']!, screenWidth),
        screenWidth > 900 ? SizedBox(width: screenWidth * 0.015) : SizedBox(width: screenWidth * 0.03),
        _buildEmailIcon(context, screenWidth),
      ],
    );
  }

  Widget _buildEmailIcon(BuildContext context, double screenWidth) {
    return InkWell(
      onTap: () => _openEmail(context),
      child: FaIcon(
        FontAwesomeIcons.envelope,
        color: Theme.of(context).textTheme.bodyLarge?.color,
      ),
    );
  }

  void _openEmail(BuildContext context) async {
    const yourEmail = 'mohamed.samir.ibrahim98@gmail.com'; // Update with your email

    // Try to launch the Gmail app first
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
      'https://mail.google.com/mail/?view=cm&fs=1&to=${Uri.encodeComponent(yourEmail)}',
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
  
  Widget _buildSocialIcon(BuildContext context, IconData icon, String url, double screenWidth) {
    return InkWell(
      onTap: () => _launchURL(url),
      child: FaIcon(
        icon,
        //size: screenWidth * 0.015, // Responsive icon size
        color: Theme.of(context).textTheme.bodyLarge?.color,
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
