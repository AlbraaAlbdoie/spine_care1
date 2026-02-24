import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController userController = TextEditingController(); // Assuming Username
  final TextEditingController repeatPasswordController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
               const SizedBox(height: 50),
               // Avatar
               Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3)
                  ),
                  child: const CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.transparent,
                    child: Icon(Icons.person, size: 50, color: Colors.white,),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'register'.tr,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 30),
            
                // Form
                 Container(
                  padding: const EdgeInsets.all(30),
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.black.withOpacity(0.3)
                        : Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    children: [
                       TextField(
                        controller: emailController,
                        decoration: InputDecoration(hintText: 'email'.tr),
                      ),
                      const SizedBox(height: 15),
                       TextField(
                        controller: nameController,
                        decoration: InputDecoration(hintText: 'full_name'.tr),
                      ),
                      const SizedBox(height: 15),
                       TextField(
                        controller: userController,
                        decoration: InputDecoration(hintText: 'user_name'.tr),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: passwordController,
                        obscureText: true,
                        decoration: InputDecoration(hintText: 'password'.tr),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: repeatPasswordController,
                        obscureText: true,
                        decoration: InputDecoration(hintText: 'confirm_password'.tr),
                      ),
                      const SizedBox(height: 30),
                      // Register Button with Loading Indicator  
                      Obx(() => SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: AuthController.instance.isLoading.value
                              ? null
                              : () {
                             if(passwordController.text != repeatPasswordController.text){
                               Get.snackbar('error'.tr, 'passwords_not_match'.tr, backgroundColor: Colors.red, colorText: Colors.white);
                               return;
                             }
                            AuthController.instance.register(
                              emailController.text.trim(),
                              passwordController.text.trim(),
                            );
                          },
                          child: AuthController.instance.isLoading.value
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : Text('register'.tr),
                        ),
                      )),
                    ],
                  ),
                 ),
                 
                 const SizedBox(height: 20),
                 GestureDetector(
                   onTap: () => Get.back(),
                   child: Text(
                     'already_have_account'.tr + '? ' + 'login'.tr,
                     style: const TextStyle(
                       color: Colors.white,
                       decoration: TextDecoration.underline,
                       decorationColor: Colors.white
                     ),
                   ),
                 ),
                 const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
