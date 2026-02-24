import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:firebase_core/firebase_core.dart';
import 'controllers/settings_controller.dart';
import 'core/theme.dart';
import 'core/routes.dart';
import 'core/translations.dart';
import 'firebase_options.dart';
import 'bindings/initial_binding.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

 
  await initializeDateFormatting();
  
 
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,  
    );
    debugPrint("✅ Firebase initialized successfully");
  } catch (e) {
    debugPrint("❌ Firebase initialization failed: $e");
    
  }
  
 
  Get.put(SettingsController());
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsController settingsController = Get.find<SettingsController>();
    
    return Obx(() => GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Spine Care',
      
      
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: settingsController.isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
      
     
      translations: AppTranslations(),
      locale: Locale(settingsController.currentLanguage.value),
      fallbackLocale: const Locale('en'),
      
      initialRoute: AppRoutes.SPLASH, 
      getPages: AppRoutes.routes,
      initialBinding: InitialBinding(), 
    ));
  }
}
