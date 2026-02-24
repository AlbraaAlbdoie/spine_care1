import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/home_controller.dart';
import 'drawer_widget.dart'; 
import 'package:image_picker/image_picker.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();


    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(
        backgroundColor: const Color(0xFF4DB6AC),
        title: Text('home'.tr, style: const TextStyle(fontFamily: 'Cairo')),
        centerTitle: true,
        leading: Container(), // Hide default back button
         actions: [
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => scaffoldKey.currentState?.openEndDrawer(),
          ),
        ],
      ),
      endDrawer: const AppDrawer(), // End Drawer for Arabic (RTL)
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Upload Card
            GestureDetector(
              onTap: () {
                _showPickerOption(context, controller);
              },
              child: Container(
                width: 300,
                height: 200,
                decoration: BoxDecoration(
                  color: const Color(0xFF80CBC4).withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Obx(() {
                  if (controller.selectedImage.value != null) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.file(controller.selectedImage.value!, fit: BoxFit.cover),
                    );
                  } else {
                     return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.cloud_upload, size: 60, color: Colors.white,),
                         const SizedBox(height: 10),
                         Text('upload_image'.tr, 
                         style: const TextStyle(color: Colors.white, fontSize: 18, fontFamily: 'Cairo'),
                         textAlign: TextAlign.center,
                         )
                      ],
                    );
                  }
                }),
              ),
            ),
            const SizedBox(height: 30),
            
            // Analyze Button (Visible only if image selected)
            Obx(() => controller.selectedImage.value != null 
              ? ElevatedButton(
                  onPressed: controller.isLoading.value ? null : () => controller.uploadImage(),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15)
                  ),
                  child: controller.isLoading.value 
                    ? const CircularProgressIndicator(color: Colors.white,) 
                    : Text('diagnose'.tr, style: const TextStyle(fontFamily: 'Cairo'),),
                )
              : const SizedBox.shrink()
            ),

             const SizedBox(height: 20),
             // Result Display
             Obx(() => controller.result.value.isNotEmpty
                ? Container(
                    padding: const EdgeInsets.all(20),
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.green)
                    ),
                    child: Text(
                      "${'result'.tr}: ${controller.result.value}",
                      style: const TextStyle(fontSize: 20, color: Colors.green, fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
                    ),
                  )
                : const SizedBox.shrink()
             )
          ],
        ),
      ),
    );
  }

  void _showPickerOption(BuildContext context, HomeController controller) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Wrap(
        children: [
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: Text('choose_from_gallery'.tr),
            onTap: () {
              Navigator.of(context).pop();
              controller.pickImage(ImageSource.gallery);
            },
          ),
          ListTile(
            leading: const Icon(Icons.photo_camera),
            title: Text('take_photo'.tr),
            onTap: () {
              Navigator.of(context).pop();
              controller.pickImage(ImageSource.camera);
            },
          ),
        ],
      ),
    );
  }
}
