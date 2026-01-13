import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme.dart';

/// Premium Snackbar Helper
class PremiumSnackbar {
  static void show({
    required String title,
    required String message,
    SnackbarType type = SnackbarType.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    Color backgroundColor;
    IconData icon;

    switch (type) {
      case SnackbarType.success:
        backgroundColor = AppTheme.success;
        icon = Icons.check_circle_rounded;
        break;
      case SnackbarType.error:
        backgroundColor = AppTheme.error;
        icon = Icons.error_rounded;
        break;
      case SnackbarType.warning:
        backgroundColor = AppTheme.warning;
        icon = Icons.warning_rounded;
        break;
      case SnackbarType.info:
        backgroundColor = AppTheme.info;
        icon = Icons.info_rounded;
        break;
    }

    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: backgroundColor,
      colorText: AppTheme.white,
      borderRadius: 16,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      duration: duration,
      icon: Icon(icon, color: AppTheme.white, size: 28),
      shouldIconPulse: false,
      boxShadows: [
        BoxShadow(
          color: backgroundColor.withOpacity(0.4),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ],
      snackStyle: SnackStyle.FLOATING,
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
      forwardAnimationCurve: Curves.easeOutCubic,
      reverseAnimationCurve: Curves.easeInCubic,
      animationDuration: const Duration(milliseconds: 400),
    );
  }

  static void success(String title, String message) {
    show(title: title, message: message, type: SnackbarType.success);
  }

  static void error(String title, String message) {
    show(title: title, message: message, type: SnackbarType.error);
  }

  static void warning(String title, String message) {
    show(title: title, message: message, type: SnackbarType.warning);
  }

  static void info(String title, String message) {
    show(title: title, message: message, type: SnackbarType.info);
  }
}

enum SnackbarType { success, error, warning, info }

/// Premium Loading Dialog
class PremiumLoading {
  static void show({String? message}) {
    Get.dialog(
      PopScope(
        canPop: false,
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: AppTheme.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryGreen.withOpacity(0.2),
                  blurRadius: 30,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(
                  width: 50,
                  height: 50,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppTheme.primaryGreen,
                    ),
                  ),
                ),
                if (message != null) ...[
                  const SizedBox(height: 20),
                  Text(
                    message,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.textDark,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: false,
      barrierColor: Colors.black45,
    );
  }

  static void hide() {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }
}

/// Premium Bottom Sheet
class PremiumBottomSheet {
  static void show({
    required Widget child,
    String? title,
    bool isDismissible = true,
    bool enableDrag = true,
  }) {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(28),
            topRight: Radius.circular(28),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (enableDrag)
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.borderLight,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            if (title != null) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textDark,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Get.back(),
                      color: AppTheme.textGrey,
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
            ],
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: child,
              ),
            ),
          ],
        ),
      ),
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      ),
      isScrollControlled: true,
    );
  }
}

/// Premium Dialog
class PremiumDialog {
  static void show({
    required String title,
    required String message,
    String? confirmText,
    String? cancelText,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    IconData? icon,
    Color? iconColor,
  }) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: (iconColor ?? AppTheme.primaryGreen).withOpacity(
                      0.1,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 40,
                    color: iconColor ?? AppTheme.primaryGreen,
                  ),
                ),
              const SizedBox(height: 20),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textDark,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                message,
                style: const TextStyle(
                  fontSize: 15,
                  color: AppTheme.textMedium,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 28),
              Row(
                children: [
                  if (cancelText != null)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: onCancel ?? () => Get.back(),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(cancelText),
                      ),
                    ),
                  if (cancelText != null && confirmText != null)
                    const SizedBox(width: 12),
                  if (confirmText != null)
                    Expanded(
                      child: ElevatedButton(
                        onPressed: onConfirm ?? () => Get.back(),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(confirmText),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void success({
    required String title,
    required String message,
    VoidCallback? onConfirm,
  }) {
    show(
      title: title,
      message: message,
      confirmText: 'OK',
      icon: Icons.check_circle_rounded,
      iconColor: AppTheme.success,
      onConfirm: onConfirm,
    );
  }

  static void error({
    required String title,
    required String message,
    VoidCallback? onConfirm,
  }) {
    show(
      title: title,
      message: message,
      confirmText: 'OK',
      icon: Icons.error_rounded,
      iconColor: AppTheme.error,
      onConfirm: onConfirm,
    );
  }

  static void confirm({
    required String title,
    required String message,
    required VoidCallback onConfirm,
    VoidCallback? onCancel,
  }) {
    show(
      title: title,
      message: message,
      confirmText: 'Confirm',
      cancelText: 'Cancel',
      icon: Icons.help_outline_rounded,
      iconColor: AppTheme.warning,
      onConfirm: onConfirm,
      onCancel: onCancel,
    );
  }
}
