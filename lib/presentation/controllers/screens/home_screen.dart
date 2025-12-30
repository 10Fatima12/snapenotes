import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../controllers/home_controller.dart';
import '../widgets/custom_button.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              // App Title
              Text(
                AppStrings.appName,
                style: Theme.of(context).textTheme.displayLarge,
              ),
              const SizedBox(height: 8),
              Text(
                AppStrings.appTagline,
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: 60),

              // Illustration
              Expanded(
                child: Center(
                  child: Container(
                    width: 250,
                    height: 250,
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(125),
                    ),
                    child: const Icon(
                      Icons.document_scanner_outlined,
                      size: 120,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Action Buttons
              CustomButton(
                text: AppStrings.scanText,
                icon: Icons.text_fields,
                onPressed: () => controller.navigateToScanner('text'),
              ),

              const SizedBox(height: 16),

              CustomButton(
                text: AppStrings.scanQRCode,
                icon: Icons.qr_code_scanner,
                onPressed: () => controller.navigateToScanner('qr'),
                isPrimary: false,
              ),

              const SizedBox(height: 16),

              // History Button
              Obx(() => OutlinedButton.icon(
                onPressed: controller.navigateToHistory,
                icon: const Icon(Icons.history),
                label: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(AppStrings.viewHistory),
                    if (controller.historyCount.value > 0) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '\${controller.historyCount.value}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.primary),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              )),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}