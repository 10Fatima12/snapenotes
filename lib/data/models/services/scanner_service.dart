import 'dart:typed_data';
import 'dart:ui';
import 'package:flutter/foundation.dart';

import 'package:camera/camera.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class ScannerService {
  final TextRecognizer _textRecognizer = TextRecognizer();

  Future<String?> extractTextFromImage(CameraImage image) async {
    try {
      // Convert camera image to bytes
      final WriteBuffer buffer = WriteBuffer();
      for (final Plane plane in image.planes) {
        buffer.putUint8List(plane.bytes);
      }
      final Uint8List bytes = buffer.done().buffer.asUint8List();

      final Size imageSize =
      Size(image.width.toDouble(), image.height.toDouble());

      final InputImageRotation rotation =
          InputImageRotation.rotation0deg;

      final InputImageFormat format =
          InputImageFormat.nv21;

      final inputImage = InputImage.fromBytes(
        bytes: bytes,
        metadata: InputImageMetadata(
          size: imageSize,
          rotation: rotation,
          format: format,
          bytesPerRow: image.planes.first.bytesPerRow,
        ),
      );

      final RecognizedText recognizedText =
      await _textRecognizer.processImage(inputImage);

      return recognizedText.text.isNotEmpty
          ? recognizedText.text
          : null;
    } catch (e) {
      debugPrint('Text recognition error: $e');
      return null;
    }
  }

  void dispose() {
    _textRecognizer.close();
  }
}
