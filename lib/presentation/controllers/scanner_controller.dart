import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../core/constants/app_strings.dart';
import '../../data/models/extracted_data_model.dart';
import '../../data/models/services/storage_service.dart';
import '../../data/models/services/scanner_service.dart';

class ScannerController extends GetxController {
  final StorageService _storageService = StorageService();
  final ScannerService _scannerService = ScannerService();

  late String scanType;
  CameraController? cameraController;
  MobileScannerController? qrController;

  final RxBool isProcessing = false.obs;
  final RxBool isInitialized = false.obs;
  final RxString extractedText = ''.obs;

  @override
  void onInit() {
    super.onInit();
    scanType = Get.arguments['scanType'] ?? 'text';
    initializeScanner();
  }

  Future<void> initializeScanner() async {
    final status = await Permission.camera.request();

    if (status.isGranted) {
      if (scanType == 'text') {
        await initializeCamera();
      } else {
        initializeQRScanner();
      }
    } else {
      Fluttertoast.showToast(msg: AppStrings.permissionDenied);
      Get.back();
    }
  }

  Future<void> initializeCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return;

      cameraController = CameraController(
        cameras.first,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await cameraController!.initialize();
      isInitialized.value = true;

      startTextScanning();
    } catch (e) {
      Fluttertoast.showToast(msg: AppStrings.errorOccurred);
    }
  }

  void initializeQRScanner() {
    qrController = MobileScannerController();
    isInitialized.value = true;
  }

  void startTextScanning() {
    cameraController?.startImageStream((image) async {
      if (isProcessing.value) return;

      isProcessing.value = true;

      final text = await _scannerService.extractTextFromImage(image);

      if (text != null && text.isNotEmpty) {
        cameraController?.stopImageStream();
        await saveExtractedData(text, 'text');
      }

      await Future.delayed(const Duration(seconds: 2));
      isProcessing.value = false;
    });
  }

  void handleQRDetection(BarcodeCapture capture) async {
    if (isProcessing.value) return;

    final barcode = capture.barcodes.firstOrNull;
    if (barcode?.rawValue != null) {
      isProcessing.value = true;

      final type =
      barcode!.format == BarcodeFormat.qrCode ? 'qr' : 'barcode';

      await saveExtractedData(barcode.rawValue!, type);
    }
  }

  Future<void> saveExtractedData(String content, String type) async {
    final data = ExtractedDataModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
      type: type,
      timestamp: DateTime.now(),
    );

    await _storageService.saveData(data);

    Fluttertoast.showToast(
      msg: 'Data extracted successfully!',
      backgroundColor: Colors.green,
    );

    Get.back(result: data);
  }

  @override
  void onClose() {
    cameraController?.dispose();
    qrController?.dispose();
    _scannerService.dispose();
    super.onClose();
  }
}