import 'package:flutter/material.dart';
import '../utils/constants.dart';

class TermsOfServiceScreen extends StatelessWidget {
  const TermsOfServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConfig.backgroundColor,
      appBar: AppBar(
        title: const Text('Terms of Service'),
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
                          Icons.description_outlined,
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
                              'Terms of Service',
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
                    'Please read these Terms of Service carefully before using ${AppConfig.appName}. By accessing or using our app, you agree to be bound by these terms.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppConfig.secondaryColor.withOpacity(0.8),
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: AppConfig.paddingLarge),
            
            // Terms Content
            _buildSection(
              context,
              'Acceptance of Terms',
              'By downloading, installing, or using ${AppConfig.appName}, you acknowledge that you have read, understood, and agree to be bound by these Terms of Service and our Privacy Policy.',
            ),
            
            _buildSection(
              context,
              'Description of Service',
              '${AppConfig.appName} is a demonstration mobile application designed to showcase admin portal functionality. The app provides:\n\n'
              '• Secure authentication system\n'
              '• Administrative interface demonstration\n'
              '• Basic navigation and user interface elements\n'
              '• Information display capabilities\n\n'
              'This app is intended for demonstration and educational purposes.',
            ),
            
            _buildSection(
              context,
              'User Responsibilities',
              'As a user of this application, you agree to:\n\n'
              '• Use the app only for its intended demonstration purposes\n'
              '• Keep your access credentials secure and confidential\n'
              '• Not attempt to reverse engineer or modify the app\n'
              '• Comply with all applicable laws and regulations\n'
              '• Report any security vulnerabilities or issues to us',
            ),
            
            _buildSection(
              context,
              'Intellectual Property',
              'All content, features, and functionality of ${AppConfig.appName} are owned by us and are protected by copyright, trademark, and other intellectual property laws. You may not:\n\n'
              '• Copy, modify, or distribute the app or its content\n'
              '• Use our trademarks or branding without permission\n'
              '• Create derivative works based on our app',
            ),
            
            _buildSection(
              context,
              'Disclaimer of Warranties',
              'This app is provided "as is" without any warranties, express or implied. We do not guarantee that:\n\n'
              '• The app will be error-free or uninterrupted\n'
              '• All features will work as expected\n'
              '• The app will meet your specific requirements\n'
              '• Any data will be preserved or backed up',
            ),
            
            _buildSection(
              context,
              'Limitation of Liability',
              'To the maximum extent permitted by law, we shall not be liable for any indirect, incidental, special, or consequential damages arising from your use of this app, including but not limited to data loss, device damage, or business interruption.',
            ),
            
            _buildSection(
              context,
              'Termination',
              'We reserve the right to terminate or suspend your access to the app at any time, without prior notice, for any reason, including breach of these Terms of Service.',
            ),
            
            _buildSection(
              context,
              'Changes to Terms',
              'We may modify these Terms of Service at any time. Updated terms will be posted within the app and will be effective immediately upon posting. Your continued use of the app constitutes acceptance of the modified terms.',
            ),
            
            _buildSection(
              context,
              'Contact Information',
              'If you have any questions about these Terms of Service, please contact us:\n\n'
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
                    Icons.gavel_outlined,
                    color: AppConfig.primaryColor,
                    size: 32,
                  ),
                  const SizedBox(height: AppConfig.paddingSmall),
                  Text(
                    'Fair and Transparent Terms',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppConfig.primaryColor,
                    ),
                  ),
                  const SizedBox(height: AppConfig.paddingSmall),
                  Text(
                    'These terms are designed to be fair and protect both users and developers while ensuring a positive experience for everyone.',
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