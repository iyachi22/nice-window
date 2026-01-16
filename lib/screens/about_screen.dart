import 'package:flutter/material.dart';
import '../utils/constants.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConfig.backgroundColor,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppConfig.paddingLarge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Text(
                  'About ${AppConfig.appName}',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppConfig.secondaryColor,
                  ),
                ),
                
                const SizedBox(height: AppConfig.paddingLarge),
                
                // App Info Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppConfig.paddingLarge),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppConfig.borderRadiusLarge),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // App Icon and Name
                      Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: AppConfig.primaryColor,
                              borderRadius: BorderRadius.circular(AppConfig.borderRadiusMedium),
                            ),
                            child: const Icon(
                              Icons.window,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                          const SizedBox(width: AppConfig.paddingMedium),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppConfig.appName,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppConfig.secondaryColor,
                                  ),
                                ),
                                Text(
                                  'by sarl nice window',
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppConfig.secondaryColor.withValues(alpha: 0.6),
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Version ${AppConfig.version}',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppConfig.secondaryColor.withValues(alpha: 0.7),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: AppConfig.paddingLarge),
                      
                      // Description
                      Text(
                        'Description',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppConfig.secondaryColor,
                        ),
                      ),
                      const SizedBox(height: AppConfig.paddingSmall),
                      Text(
                        'Nice Window is an innovative application that empowers you to create and design your own custom windows. Whether you\'re looking to design unique window styles, explore different materials, or visualize your perfect window setup, our app provides the tools and inspiration you need. This admin portal serves as a demonstration of our platform\'s capabilities, featuring secure authentication and a clean, professional interface.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppConfig.secondaryColor.withValues(alpha: 0.8),
                          height: 1.5,
                        ),
                      ),
                      
                      const SizedBox(height: AppConfig.paddingLarge),
                      
                      // Contact Info
                      Text(
                        'Contact Information',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppConfig.secondaryColor,
                        ),
                      ),
                      const SizedBox(height: AppConfig.paddingSmall),
                      
                      _buildInfoRow(
                        context,
                        Icons.email_outlined,
                        'Email',
                        'support@nicewindow.com',
                      ),
                      
                      const SizedBox(height: AppConfig.paddingSmall),
                      
                      _buildInfoRow(
                        context,
                        Icons.web_outlined,
                        'Website',
                        'www.nicewindow.com',
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: AppConfig.paddingXLarge),
                
                // Copyright
                Center(
                  child: Text(
                    '© 2024 Nice Window. All rights reserved.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppConfig.secondaryColor.withValues(alpha: 0.5),
                    ),
                  ),
                ),
                
                // Extra bottom padding
                const SizedBox(height: AppConfig.paddingLarge),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildInfoRow(BuildContext context, IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: AppConfig.primaryColor,
        ),
        const SizedBox(width: AppConfig.paddingSmall),
        Text(
          '$label: ',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            color: AppConfig.secondaryColor,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppConfig.secondaryColor.withValues(alpha: 0.8),
            ),
          ),
        ),
      ],
    );
  }
}