import 'package:get/get.dart';
import '../../presentation/controllers/screens/home_screen.dart';
import '../../presentation/controllers/screens/scanner_screen.dart';
import '../../presentation/controllers/screens/history_screen.dart';
import '../../presentation/controllers/screens/detail_screen.dart';
import '../../presentation/controllers/home_controller.dart';
import '../../presentation/controllers/scanner_controller.dart';
import '../../presentation/controllers/history_controller.dart';

class AppRoutes {
  static const String home = '/';
  static const String scanner = '/scanner';
  static const String history = '/history';
  static const String detail = '/detail';

  static List<GetPage> routes = [
    GetPage(
      name: home,
      page: () => const HomeScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => HomeController());
      }),
    ),
    GetPage(
      name: scanner,
      page: () => const ScannerScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ScannerController());
      }),
    ),
    GetPage(
      name: history,
      page: () => const HistoryScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => HistoryController());
      }),
    ),
    GetPage(
      name: detail,
      page: () => const DetailScreen(),
    ),
  ];
}