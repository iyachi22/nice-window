import 'package:flutter/material.dart';
import '../utils/constants.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConfig.backgroundColor,
      appBar: AppBar(
        title: const Text('Privacy Policy'),
        backgroundColor: AppConfig.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConfig.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppConfig.paddingLarge),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppConfig.borderRadiusLarge),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppConfig.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppConfig.borderRadiusMedium),
                        ),
                        child: const Icon(
                          Icons.privacy_tip_outlined,
                          color: AppConfig.primaryColor,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: AppConfig.paddingMedium),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Privacy Policy',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppConfig.secondaryColor,
                              ),
                            ),
                            Text(
                              'Last updated: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppConfig.secondaryColor.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: AppConfig.paddingMedium),
                  
                  Text(
                    'This Privacy Policy describes how ${AppConfig.appName} collects, uses, and protects your information when you use our mobile application.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppConfig.secondaryColor.withOpacity(0.8),
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: AppConfig.paddingLarge),
            
            // Privacy Policy Content
            _buildSection(
              context,
              'Information We Collect',
              'Our application is designed as a demonstration app with minimal data collection:\n\n'
              '• Authentication Data: We store your access session locally on your device\n'
              '• Device Information: Basic device information for app functionality\n'
              '• Usage Data: Anonymous usage statistics to improve app performance\n\n'
              'We do not collect personal information such as names, email addresses, or contact details.',
            ),
            
            _buildSection(
              context,
              'How We Use Information',
              'The limited information we collect is used solely for:\n\n'
              '• Providing app functionality and authentication\n'
              '• Maintaining app security and preventing unauthorized access\n'
              '• Improving app performance and user experience\n'
              '• Ensuring compliance with Google Play Store policies',
            ),
            
            _buildSection(
              context,
              'Data Storage and Security',
              'We are committed to protecting your information:\n\n'
              '• All data is stored locally on your device\n'
              '• No personal data is transmitted to external servers\n'
              '• Authentication sessions are encrypted and secure\n'
              '• Data is automatically cleared when you logout or uninstall the app',
            ),
            
            _buildSection(
              context,
              'Third-Party Services',
              'Our app may use third-party services for:\n\n'
              '• Google Play Services for app distribution and updates\n'
              '• Android system services for basic app functionality\n\n'
              'These services have their own privacy policies and terms of service.',
            ),
            
            _buildSection(
              context,
              'Children\'s Privacy',
              'Our app is not intended for children under 13 years of age. We do not knowingly collect personal information from children under 13. If you are a parent or guardian and believe your child has provided us with personal information, please contact us.',
            ),
            
            _buildSection(
              context,
              'Changes to Privacy Policy',
              'We may update this Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy within the app. Changes are effective immediately upon posting.',
            ),
            
            _buildSection(
              context,
              'Contact Information',
              'If you have any questions about this Privacy Policy, please contact us:\n\n'
              'Email: support@nicewindow.com\n'
              'Website: www.nicewindow.com\n\n'
              'We will respond to your inquiries within 48 hours.',
            ),
            
            const SizedBox(height: AppConfig.paddingLarge),
            
            // Footer
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppConfig.paddingLarge),
              decoration: BoxDecoration(
                color: AppConfig.primaryColor.withOpacity(0.05),
                borderRadius: BorderRadius.circular(AppConfig.borderRadiusLarge),
                border: Border.all(
                  color: AppConfig.primaryColor.withOpacity(0.1),
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.verified_user_outlined,
                    color: AppConfig.primaryColor,
                    size: 32,
                  ),
                  const SizedBox(height: AppConfig.paddingSmall),
                  Text(
                    'Your Privacy Matters',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppConfig.primaryColor,
                    ),
                  ),
                  const SizedBox(height: AppConfig.paddingSmall),
                  Text(
                    'We are committed to protecting your privacy and ensuring transparency in how we handle your information.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppConfig.secondaryColor.withOpacity(0.7),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSection(BuildContext context, String title, String content) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: AppConfig.paddingLarge),
      padding: const EdgeInsets.all(AppConfig.paddingLarge),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConfig.borderRadiusLarge),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppConfig.secondaryColor,
            ),
          ),
          const SizedBox(height: AppConfig.paddingMedium),
          Text(
            content,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppConfig.secondaryColor.withOpacity(0.8),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}