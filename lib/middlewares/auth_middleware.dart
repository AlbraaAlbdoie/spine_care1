import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    if (AuthController.instance.currentUser == null) {
      return const RouteSettings(name: '/login');
    }
    return null;
  }
}
