import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:share_plus/share_plus.dart';
import '../../core/constants/app_strings.dart';
import '../../data/models/extracted_data_model.dart';
import '../../data/models/services/storage_service.dart';

class HistoryController extends GetxController {
  final StorageService _storageService = StorageService();

  final RxList<ExtractedDataModel> historyList = <ExtractedDataModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadHistory();
  }

  void loadHistory() {
    isLoading.value = true;
    historyList.value = _storageService.getAllData();
    isLoading.value = false;
  }

  Future<void> deleteItem(String id) async {
    await _storageService.deleteData(id);
    loadHistory();
    Fluttertoast.showToast(msg: AppStrings.dataDeleted);
  }

  Future<void> clearAllHistory() async {
    await _storageService.clearAllData();
    loadHistory();
    Fluttertoast.showToast(msg: AppStrings.allDataCleared);
  }

  void copyToClipboard(String content) {
    Clipboard.setData(ClipboardData(text: content));
    Fluttertoast.showToast(msg: AppStrings.copiedToClipboard);
  }

  void shareData(String content) {
    Share.share(content);
  }

  void refreshHistory() {
    loadHistory();
  }
}