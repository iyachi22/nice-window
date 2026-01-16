import 'package:flutter/material.dart';
import '../utils/constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConfig.backgroundColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppConfig.paddingLarge),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App Icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppConfig.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConfig.borderRadiusLarge),
                ),
                child: const Icon(
                  Icons.inbox_outlined,
                  size: 40,
                  color: AppConfig.primaryColor,
                ),
              ),
              
              const SizedBox(height: AppConfig.paddingLarge),
              
              // No Data Message
              Text(
                'No data available',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppConfig.secondaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              
              const SizedBox(height: AppConfig.paddingMedium),
              
              Text(
                'There is currently no data to display.\nCheck back later for updates.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppConfig.secondaryColor.withOpacity(0.7),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}