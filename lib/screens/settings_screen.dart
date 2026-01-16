import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import 'auth_screen.dart';
import 'privacy_policy_screen.dart';
import 'terms_of_service_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    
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
                  'Settings',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppConfig.secondaryColor,
                  ),
                ),
                
                const SizedBox(height: AppConfig.paddingLarge),
                
                // Settings Card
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
                      // App Information Section
                      Text(
                        'App Information',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppConfig.secondaryColor,
                        ),
                      ),
                      
                      const SizedBox(height: AppConfig.paddingMedium),
                      
                      _buildSettingItem(
                        context,
                        Icons.info_outline,
                        'App Name',
                        AppConfig.appName,
                      ),
                      
                      _buildSettingItem(
                        context,
                        Icons.tag_outlined,
                        'Version',
                        AppConfig.version,
                      ),
                      
                      const SizedBox(height: AppConfig.paddingLarge),
                      
                      // Account Section
                      Text(
                        'Account',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppConfig.secondaryColor,
                        ),
                      ),
                      
                      const SizedBox(height: AppConfig.paddingMedium),
                      
                      _buildSettingItem(
                        context,
                        Icons.person_outline,
                        'User Type',
                        'Administrator',
                      ),
                      
                      _buildSettingItem(
                        context,
                        Icons.access_time_outlined,
                        'Login Time',
                        _formatLoginTime(authService.getCurrentUser()?.loginTime),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: AppConfig.paddingLarge),
                
                // Legal Section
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
                      Text(
                        'Legal & Privacy',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppConfig.secondaryColor,
                        ),
                      ),
                      
                      const SizedBox(height: AppConfig.paddingMedium),
                      
                      _buildClickableSettingItem(
                        context,
                        Icons.privacy_tip_outlined,
                        'Privacy Policy',
                        'View our privacy policy',
                        () => _navigateToPrivacyPolicy(context),
                      ),
                      
                      _buildClickableSettingItem(
                        context,
                        Icons.description_outlined,
                        'Terms of Service',
                        'View terms and conditions',
                        () => _navigateToTermsOfService(context),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: AppConfig.paddingLarge),
                
                // Logout Button
                CustomButton(
                  text: 'Logout',
                  onPressed: () => _handleLogout(context, authService),
                  backgroundColor: AppConfig.errorColor,
                  icon: Icons.logout,
                ),
                
                const SizedBox(height: AppConfig.paddingLarge),
                
                // Footer
                Center(
                  child: Text(
                    'Logged in as Administrator',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppConfig.secondaryColor.withValues(alpha: 0.5),
                    ),
                  ),
                ),
                
                // Add extra padding at bottom for better scrolling
                const SizedBox(height: AppConfig.paddingXLarge),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildSettingItem(BuildContext context, IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppConfig.paddingSmall),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: AppConfig.primaryColor,
          ),
          const SizedBox(width: AppConfig.paddingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppConfig.secondaryColor.withValues(alpha: 0.7),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppConfig.secondaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildClickableSettingItem(
    BuildContext context,
    IconData icon,
    String label,
    String subtitle,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConfig.borderRadiusMedium),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppConfig.paddingMedium,
          horizontal: AppConfig.paddingSmall,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: AppConfig.primaryColor,
            ),
            const SizedBox(width: AppConfig.paddingMedium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppConfig.secondaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppConfig.secondaryColor.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: AppConfig.secondaryColor.withValues(alpha: 0.5),
            ),
          ],
        ),
      ),
    );
  }
  
  String _formatLoginTime(DateTime? loginTime) {
    if (loginTime == null) return 'Unknown';
    
    final now = DateTime.now();
    final difference = now.difference(loginTime);
    
    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours} hours ago';
    } else {
      return '${loginTime.day}/${loginTime.month}/${loginTime.year}';
    }
  }
  
  void _navigateToPrivacyPolicy(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const PrivacyPolicyScreen(),
      ),
    );
  }
  
  void _navigateToTermsOfService(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const TermsOfServiceScreen(),
      ),
    );
  }
  
  void _handleLogout(BuildContext context, AuthService authService) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                authService.logout();
                Navigator.of(context).pop();
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (context) => const AuthScreen(),
                  ),
                  (route) => false,
                );
              },
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }
}
