import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../data/portfolio_data.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }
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
                l10n.contactMe,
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
          child: AnimationConfiguration.synchronized(
            duration: const Duration(milliseconds: 800),
            child: FadeInAnimation(
              duration: const Duration(milliseconds: 800),
              child: _buildContactInfo(context, l10n, screenWidth),
            ),
          ),
        ),
        SizedBox(width: screenWidth * 0.025),
        Expanded(
          flex: 2,
          child: AnimationConfiguration.synchronized(
            duration: const Duration(milliseconds: 800),
            child: FadeInAnimation(
              duration: const Duration(milliseconds: 800),
              child: _buildContactForm(context, l10n, screenWidth),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context, AppLocalizations l10n, double screenWidth) {
    return Column(
      children: [
        AnimationConfiguration.synchronized(
          duration: const Duration(milliseconds: 800),
          child: FadeInAnimation(
            duration: const Duration(milliseconds: 800),
            child: _buildContactInfo(context, l10n, screenWidth),
          ),
        ),
        SizedBox(height: screenWidth * 0.06),
        AnimationConfiguration.synchronized(
          duration: const Duration(milliseconds: 800),
          child: FadeInAnimation(
            duration: const Duration(milliseconds: 800),
            child: _buildContactForm(context, l10n, screenWidth),
          ),
        ),
      ],
    );
  }

  Widget _buildContactInfo(BuildContext context, AppLocalizations l10n, double screenWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInfoTile(
          context,
          Icons.email,
          l10n.email,
          PortfolioData.personalInfo['email'] as String,
          screenWidth,
        ),
        SizedBox(height: screenWidth * 0.015),
        _buildInfoTile(
          context,
          Icons.phone,
          l10n.phone,
          PortfolioData.personalInfo['phone'] as String,
          screenWidth,
        ),
        SizedBox(height: screenWidth * 0.015),
        _buildInfoTile(
          context,
          Icons.location_on,
          l10n.location,
          PortfolioData.personalInfo['location'] as String,
          screenWidth,
        ),
      ],
    );
  }

  Widget _buildInfoTile(BuildContext context, IconData icon, String title, String subtitle, double screenWidth) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          //size: screenWidth * 0.025,
          color: Theme.of(context).primaryColor,
        ),
        SizedBox(width: screenWidth * 0.015),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  //fontSize: screenWidth * 0.015,
                ),
              ),
              SizedBox(height: screenWidth * 0.005),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  //fontSize: screenWidth * 0.012,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContactForm(BuildContext context, AppLocalizations l10n, double screenWidth) {
    // final _formKey = GlobalKey<FormState>();
    // final _nameController = TextEditingController();
    // final _emailController = TextEditingController();
    // final _subjectController = TextEditingController();
    // final _messageController = TextEditingController();

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: l10n.yourName,
                    //labelStyle: TextStyle(fontSize: screenWidth * 0.012),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.nameRequired;
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(width: screenWidth * 0.015),
              Expanded(
                child: TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: l10n.yourEmail,
                    //labelStyle: TextStyle(fontSize: screenWidth * 0.012),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.emailRequired;
                    }
                    if (!value.contains('@')) {
                      return l10n.emailInvalid;
                    }
                    return null;
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: screenWidth * 0.015),
          TextFormField(
            controller: _subjectController,
            decoration: InputDecoration(
              labelText: l10n.subject,
              //labelStyle: TextStyle(fontSize: screenWidth * 0.012),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return l10n.subjectRequired;
              }
              return null;
            },
          ),
          SizedBox(height: screenWidth * 0.015),
          TextFormField(
            controller: _messageController,
            maxLines: 6,
            decoration: InputDecoration(
              labelText: l10n.message,
              //labelStyle: TextStyle(fontSize: screenWidth * 0.012),
              alignLabelWithHint: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return l10n.messageRequired;
              }
              return null;
            },
          ),
          SizedBox(height: screenWidth * 0.02),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                _sendEmail(context,);
              }
            },
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02, vertical: screenWidth * 0.01),
              minimumSize: const Size(double.infinity, 50),
            ),
            child: Text(
              l10n.send,
              //style: TextStyle(fontSize: screenWidth * 0.015),
            ),
          ),
        ],
      ),
    );
  }

  void _sendEmail(BuildContext context) async {
  if (_formKey.currentState!.validate()) {
    final l10n = AppLocalizations.of(context)!;
    final String name = _nameController.text.trim();
    final String email = _emailController.text.trim();
    final String subject = _subjectController.text.trim();
    final String message = _messageController.text.trim();

    // Replace with your actual email address
    const yourEmail = 'mohamed.samir.ibrahim98@gmail.com'; // Update with your email

    // Try to launch the Gmail app first
    final gmailAppUri = Uri.parse('googlegmail:///co?to=${Uri.encodeComponent(yourEmail)}&subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent('Name: $name\nEmail: $email\n\nMessage:\n$message')}');
    print('Attempting to launch Gmail app: $gmailAppUri');

    try {
      if (await canLaunchUrl(gmailAppUri)) {
        await launchUrl(gmailAppUri, mode: LaunchMode.externalApplication);
        _clearForm();
        return; // Exit if the Gmail app was launched successfully
      } else {
        print('Cannot launch Gmail app, falling back to Gmail web.');
      }
    } catch (e) {
      print('Gmail app launch failed: $e');
    }

    // Fallback to Gmail web client
    final gmailWebUri = Uri.parse(
      'https://mail.google.com/mail/?view=cm&fs=1&to=${Uri.encodeComponent(yourEmail)}&su=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent('Name: $name\nEmail: $email\n\nMessage:\n$message')}',
    );

    print('Falling back to Gmail web: $gmailWebUri');
    try {
      if (await canLaunchUrl(gmailWebUri)) {
        await launchUrl(gmailWebUri, mode: LaunchMode.externalApplication);
        _clearForm();
      } else {
       print(l10n.emailSendError);
      }
    } catch (e) {
      print('Gmail web launch failed: $e');
      print(l10n.emailSendError);
    }
  }
}

  void _clearForm() {
    _nameController.clear();
    _emailController.clear();
    _subjectController.clear();
    _messageController.clear();
  }
}