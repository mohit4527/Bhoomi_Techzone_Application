import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../routes/app_pages.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    debugPrint('🔵 Splash Screen Initialized');
    _navigateToLogin();
  }

  void _navigateToLogin() {
    debugPrint('⏳ Starting 4 second timer...');
    Future.delayed(const Duration(seconds: 4), () {
      debugPrint('✅ Timer completed! Attempting navigation...');
      try {
        if (Get.currentRoute != Routes.LOGIN) {
          debugPrint('📍 Current route: ${Get.currentRoute}');
          Get.offAllNamed(Routes.LOGIN);
          debugPrint('✅ Navigation command executed');
        } else {
          debugPrint('⚠️ Already on login screen');
        }
      } catch (e, stackTrace) {
        debugPrint('❌ Navigation error: $e');
        debugPrint('❌ Stack trace: $stackTrace');
      }
    });
  }
}
