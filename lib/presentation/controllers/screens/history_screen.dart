import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_routes.dart';
import '../../controllers/history_controller.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/history_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/loading_indicator.dart';

class HistoryScreen extends GetView<HistoryController> {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppStrings.historyTitle,
        actions: [
          Obx(() => controller.historyList.isNotEmpty
              ? IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () => _showClearAllDialog(context),
          )
              : const SizedBox.shrink()),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CustomLoadingIndicator());
        }

        if (controller.historyList.isEmpty) {
          return const EmptyState(
            icon: Icons.history,
            title: AppStrings.noHistory,
            subtitle: AppStrings.noHistorySubtitle,
          );
        }

        return RefreshIndicator(
          onRefresh: () async => controller.refreshHistory(),
          color: AppColors.primary,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.historyList.length,
            itemBuilder: (context, index) {
              final item = controller.historyList[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Slidable(
                  key: Key(item.id),
                  endActionPane: ActionPane(
                    motion: const ScrollMotion(),
                    children: [
                      SlidableAction(
                        onPressed: (_) => controller.copyToClipboard(item.content),
                        backgroundColor: AppColors.copy,
                        foregroundColor: Colors.white,
                        icon: Icons.copy,
                        label: AppStrings.copy,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          bottomLeft: Radius.circular(12),
                        ),
                      ),
                      SlidableAction(
                        onPressed: (_) => controller.shareData(item.content),
                        backgroundColor: AppColors.share,
                        foregroundColor: Colors.white,
                        icon: Icons.share,
                        label: AppStrings.share,
                      ),
                      SlidableAction(
                        onPressed: (_) => controller.deleteItem(item.id),
                        backgroundColor: AppColors.delete,
                        foregroundColor: Colors.white,
                        icon: Icons.delete,
                        label: AppStrings.delete,
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(12),
                          bottomRight: Radius.circular(12),
                        ),
                      ),
                    ],
                  ),
                  child: HistoryCard(
                    data: item,
                    onTap: () => Get.toNamed(
                      AppRoutes.detail,
                      arguments: item,
                    )?.then((_) => controller.refreshHistory()),
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }

  void _showClearAllDialog(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: const Text('Clear All History?'),
        content: const Text(
          'This will permanently delete all scanned data. This action cannot be undone.',
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              controller.clearAllHistory();
              Get.back();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.delete,
            ),
            child: const Text(AppStrings.confirm),
          ),
        ],
      ),
    );
  }
}