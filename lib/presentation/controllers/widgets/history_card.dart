import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/utils/date_formatter.dart';
import '../../../data/models/extracted_data_model.dart';

class HistoryCard extends StatelessWidget {
  final ExtractedDataModel data;
  final VoidCallback onTap;

  const HistoryCard({
    Key? key,
    required this.data,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Type Icon
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _getTypeColor().withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    _getTypeIcon(),
                    size: 20,
                    color: _getTypeColor(),
                  ),
                ),
                const SizedBox(width: 12),

                // Type Label
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _getTypeLabel(),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        DateFormatter.format(data.timestamp),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),

                // Arrow Icon
                const Icon(
                  Icons.chevron_right,
                  color: AppColors.textLight,
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Content Preview
            Text(
              data.content,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Color _getTypeColor() {
    switch (data.type) {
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

  IconData _getTypeIcon() {
    switch (data.type) {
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

  String _getTypeLabel() {
    switch (data.type) {
      case 'text':
        return 'Text Scan';
      case 'qr':
        return 'QR Code';
      case 'barcode':
        return 'Barcode';
      default:
        return 'Scan';
    }
  }
}