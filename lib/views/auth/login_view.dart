import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isRememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0), // Full width background
            child: Column(
              children: [
                const SizedBox(height: 50),
                // Logo Section
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.5),
                        blurRadius: 20,
                        spreadRadius: 5,
                      )
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 80,
                    backgroundColor: Colors.white, // White background for a professional look
                    child: Padding(
                      padding: const EdgeInsets.all(15.0), // Adjust padding as needed
                      child: Image.asset(
                        'asset/logo.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'app_name'.tr,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'app_name'.tr,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 40),
                
                // Form Container
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 30),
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
                        decoration: InputDecoration(
                          hintText: 'email'.tr,
                          prefixIcon: null, 
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: 'password'.tr,
                        ),
                      ),
                      const SizedBox(height: 30),
                      // Login Button with Loading Indicator
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Obx(() => SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: AuthController.instance.isLoading.value
                                ? null
                                : () {
                                    AuthController.instance.login(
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
                                : Text('login'.tr),
                          ),
                        )),
                      ),
                         const SizedBox(height: 15),
                         // Google Sign In Button with Loading Indicator
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 5),
                           child: Obx(() => SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.black87
                            ),
                            onPressed: AuthController.instance.isLoading.value
                                ? null
                                : () {
                                    AuthController.instance.googleSignIn();
                                  },
                            icon: AuthController.instance.isLoading.value
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(Colors.black87),
                                    ),
                                  )
                                : Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: Image.network(
                                      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/768px-Google_%22G%22_logo.svg.png',
                                      height: 24,
                                      width: 24,
                                    ),
                                  ),
                            label: Text('or_login_with'.tr + ' Google'),
                          ),
                        )),
                         ),


                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                           Row(
                             children: [
                               Checkbox(
                                 value: isRememberMe, 
                                 onChanged: (val) => setState(() => isRememberMe = val!),
                                 side: const BorderSide(color: Colors.white),
                                 checkColor: const Color(0xFF4DB6AC),
                                 activeColor: Colors.white,
                               ),
                               Text('remember_me'.tr, style: const TextStyle(color: Colors.white)),
                             ],
                           ),
                           TextButton(
                             onPressed: (){}, 
                             child: Text('forgot_password'.tr, style: const TextStyle(color: Colors.white, decoration: TextDecoration.underline, decorationColor: Colors.white))
                           )
                        ],
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('already_have_account'.tr, style: const TextStyle(color: Colors.white70)),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => Get.toNamed('/register'),
                      child: Text(
                        'register'.tr,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.white),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
