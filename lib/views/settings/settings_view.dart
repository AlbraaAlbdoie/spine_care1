import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/settings_controller.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsController settingsController = Get.find<SettingsController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('settings'.tr, style: const TextStyle(fontFamily: 'Cairo')),
        backgroundColor: const Color(0xFF4DB6AC),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Theme Setting
            Obx(() => Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF80CBC4),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Row(
                     children: [
                       const Icon(Icons.dark_mode_outlined, color: Colors.white,),
                       const SizedBox(width: 10),
                       Text('theme'.tr, style: const TextStyle(color: Colors.white, fontSize: 18, fontFamily: 'Cairo')),
                     ],
                   ),
                   Row(
                     children: [
                       Text('dark_mode'.tr, style: const TextStyle(color: Colors.white, fontFamily: 'Cairo')),
                       Switch(
                         value: settingsController.isDarkMode.value, 
                         onChanged: (val) {
                           settingsController.toggleDarkMode(val);
                         },
                         activeColor: Colors.white,
                         activeTrackColor: Colors.black,
                       )
                     ],
                   )
                ],
              ),
            )),
            const SizedBox(height: 20),
            
            // Language Setting
            Obx(() => Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              decoration: BoxDecoration(
                color: const Color(0xFF80CBC4),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                     children: [
                       const Icon(Icons.language, color: Colors.white,),
                       const SizedBox(width: 10),
                       Text('language'.tr, style: const TextStyle(color: Colors.white, fontSize: 18, fontFamily: 'Cairo')),
                     ],
                   ),
                   DropdownButton<String>(
                     dropdownColor: const Color(0xFF80CBC4),
                     value: settingsController.languageDisplayName,
                     icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                     underline: Container(),
                     style: const TextStyle(color: Colors.white, fontFamily: 'Cairo', fontSize: 16),
                     onChanged: (String? newValue) {
                       if (newValue != null) {
                         String langCode = newValue == 'العربية' ? 'ar' : 'en';
                         settingsController.changeLanguage(langCode);
                       }
                     },
                     items: <String>['العربية', 'English']
                         .map<DropdownMenuItem<String>>((String value) {
                       return DropdownMenuItem<String>(
                         value: value,
                         child: Text(value),
                       );
                     }).toList(),
                   ),
                ],
              ),
            )),
             const SizedBox(height: 20),
             
             // About App
              // About App
              GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => Dialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset('asset/logo.png', width: 40, height: 40),
                            const SizedBox(height: 15),
                            Text(
                              '${'developed_by'.tr}\n'
                              '${'team_name'.tr}\n\n'
                              '${'supervisors'.tr}\n'
                              'م/ البراء عادل احمد البدوي\n'
                              'م/ ادم محمد الصلاحي\n'
                              'م/ نادر امين العواضي\n'
                              'م/ اسامة احمد عبد الخالق اللصنه\n'
                              'م/ المنذز نعمان المشرقي',
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontFamily: 'Cairo', height: 1.5),
                            ),
                            const SizedBox(height: 10),
                             Text('version'.tr, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () => Get.back(),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4DB6AC),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
                              ),
                              child: Text('ok'.tr, style: const TextStyle(color: Colors.white, fontFamily: 'Cairo')),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  decoration: BoxDecoration(
                    color: const Color(0xFF80CBC4),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, color: Colors.white,),
                      const SizedBox(width: 10),
                      Text('about_app'.tr, style: const TextStyle(color: Colors.white, fontSize: 18, fontFamily: 'Cairo')),
                    ],
                  ),
                ),
              ),

          ],
        ),
      ),
    );
  }
}
