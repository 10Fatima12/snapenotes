import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/constants/app_routes.dart';
import 'core/constants/theme/app_theme.dart';
import 'data/models/extracted_data_model.dart';

void main() async {
WidgetsFlutterBinding.ensureInitialized();

// Initialize Hive
await Hive.initFlutter();
Hive.registerAdapter(ExtractedDataModelAdapter());
await Hive.openBox<ExtractedDataModel>('extracted_data');

// Set system UI overlay style
SystemChrome.setSystemUIOverlayStyle(
const SystemUiOverlayStyle(
statusBarColor: Colors.transparent,
statusBarIconBrightness: Brightness.dark,
),
);

runApp(const SnapNoteApp());
}

class SnapNoteApp extends StatelessWidget {
const SnapNoteApp({Key? key}) : super(key: key);

@override
Widget build(BuildContext context) {
return GetMaterialApp(
title: 'SnapNote',
debugShowCheckedModeBanner: false,
theme: AppTheme.lightTheme,
initialRoute: AppRoutes.home,
getPages: AppRoutes.routes,
);
}
}