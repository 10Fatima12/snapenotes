import 'package:get/get.dart';
import '../../core/constants/app_routes.dart';
import '../../data/models/services/storage_service.dart';

class HomeController extends GetxController {
  final StorageService _storageService = StorageService();

  final RxInt historyCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    updateHistoryCount();
  }

  void updateHistoryCount() {
    historyCount.value = _storageService.getDataCount();
  }

  void navigateToScanner(String scanType) {
    Get.toNamed(
      AppRoutes.scanner,
      arguments: {'scanType': scanType},
    )?.then((_) => updateHistoryCount());
  }

  void navigateToHistory() {
    Get.toNamed(AppRoutes.history)?.then((_) => updateHistoryCount());
  }
}