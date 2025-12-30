import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/utils/date_formatter.dart';
import '../../../data/models/extracted_data_model.dart';
import '../../../data/models/services/storage_service.dart';
import '../widgets/custom_app_bar.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ExtractedDataModel data = Get.arguments as ExtractedDataModel;
    final StorageService storageService = StorageService();

    return Scaffold(
      appBar: CustomAppBar(
        title: AppStrings.extractedData,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _showDeleteDialog(context, data.id, storageService),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Type Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _getTypeColor(data.type).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: _getTypeColor(data.type),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _getTypeIcon(data.type),
                    size: 16,
                    color: _getTypeColor(data.type),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _getTypeLabel(data.type),
                    style: TextStyle(
                      color: _getTypeColor(data.type),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Timestamp
            Row(
              children: [
                const Icon(
                  Icons.access_time,
                  size: 16,
                  color: AppColors.textLight,
                ),
                const SizedBox(width: 6),
                Text(
                  DateFormatter.format(data.timestamp),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Content Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: SelectableText(
                data.content,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),

            const SizedBox(height: 32),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: data.content));
                      Fluttertoast.showToast(msg: AppStrings.copiedToClipboard);
                    },
                    icon: const Icon(Icons.copy, size: 20),
                    label: const Text(AppStrings.copy),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Share.share(data.content),
                    icon: const Icon(Icons.share, size: 20),
                    label: const Text(AppStrings.share),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.primary),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(
      BuildContext context,
      String id,
      StorageService storageService,
      ) {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Data?'),
        content: const Text('This will permanently delete this extracted data.'),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              await storageService.deleteData(id);
              Get.back(); // Close dialog
              Get.back(); // Go back to history
              Fluttertoast.showToast(msg: AppStrings.dataDeleted);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.delete,
            ),
            child: const Text(AppStrings.delete),
          ),
        ],
      ),
    );
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'text':
        return AppColors.primary;
      case 'qr':
        return AppColors.info;
      case 'barcode':
        return AppColors.success;
      default:
        return AppColors.textSecondary;
    }
  }

  IconData _getTypeIcon(String type) {
    switch (type) {
      case 'text':
        return Icons.text_fields;
      case 'qr':
        return Icons.qr_code;
      case 'barcode':
        return Icons.barcode_reader;
      default:
        return Icons.document_scanner;
    }
  }

  String _getTypeLabel(String type) {
    switch (type) {
      case 'text':
        return AppStrings.typeText;
      case 'qr':
        return AppStrings.typeQR;
      case 'barcode':
        return AppStrings.typeBarcode;
      default:
        return 'Unknown';
    }
  }
}