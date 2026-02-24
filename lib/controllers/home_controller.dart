import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'dart:io';
// import '../../services/api_service.dart'; // Will be created

class HomeController extends GetxController {
  final ImagePicker _picker = ImagePicker();
  Rx<File?> selectedImage = Rx<File?>(null);
  RxBool isLoading = false.obs;
  RxString result = "".obs;

  Future<void> pickImage(ImageSource source) async {
    final XFile? image = await _picker.pickImage(source: source);
    if (image != null) {
      selectedImage.value = File(image.path);
      // Reset result when new image picked
      result.value = ""; 
    }
  }

  Future<void> uploadImage() async {
    if (selectedImage.value == null) {
      Get.snackbar("Error", "Please select an image first",
       backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    isLoading.value = true;
    try {
      // TODO: Call ApiService here
      // var response = await ApiService.uploadImage(selectedImage.value!);
      // result.value = response;
      
      // Mocking response for now
      await Future.delayed(const Duration(seconds: 2));
      result.value = "Normal Spine (Mock Result)"; 

    } catch (e) {
      Get.snackbar("Error", "Failed to analyze image", 
      backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}
