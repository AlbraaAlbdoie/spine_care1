import 'package:get/get.dart';
import '../views/auth/login_view.dart';
import '../views/splash_screen.dart';
import '../views/auth/register_view.dart';
import '../views/spine_scan_page.dart'; // Replaces HomeView
import '../views/settings/settings_view.dart';
import '../middlewares/auth_middleware.dart';

class AppRoutes {
  static const SPLASH = '/splash';

  static final routes = [
    GetPage(name: SPLASH, page: () => const SplashScreen()),
    GetPage(name: '/login', page: () => const LoginView()),
    GetPage(name: '/register', page: () => const RegisterView()),
    GetPage(
      name: '/home', 
      page: () => const SpineScanPage(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: '/settings', 
      page: () => const SettingsView(),
      middlewares: [AuthMiddleware()],
    ),
  ];
}
