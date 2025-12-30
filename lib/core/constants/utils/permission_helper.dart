import 'package:permission_handler/permission_handler.dart';
import 'package:fluttertoast/fluttertoast.dart';

class PermissionHelper {
  static Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();

    if (status.isGranted) {
      return true;
    } else if (status.isDenied) {
      Fluttertoast.showToast(
        msg: 'Camera permission is required to scan',
      );
      return false;
    } else if (status.isPermanentlyDenied) {
      Fluttertoast.showToast(
        msg: 'Please enable camera permission in settings',
      );
      await openAppSettings();
      return false;
    }

    return false;
  }
}