import 'package:get/get.dart';

import '../screens/auth/verify_code_screen.dart';
import '../screens/auth/reset_password_screen.dart';

class AuthController extends GetxController {
  // =========================
  // LOGIN STATE
  // =========================
  var isLoginLoading = false.obs;
  var obscurePassword = true.obs;

  // =========================
  // FORGOT PASSWORD STATE
  // =========================
  var method = "email".obs;
  var input = "".obs;
  var isSendingCode = false.obs;

  // =========================
  // VERIFY STATE
  // =========================
  var isVerifying = false.obs;

  // =========================
  // RESET PASSWORD STATE
  // =========================
  var isResetting = false.obs;

  // =========================
  // LOGIN
  // =========================
  void login() async {
    if (isLoginLoading.value) return;

    isLoginLoading.value = true;

    await Future.delayed(const Duration(seconds: 2));

    isLoginLoading.value = false;

    // TODO: Firebase / API
  }

  void togglePassword() {
    obscurePassword.value = !obscurePassword.value;
  }

  // =========================
  // FORGOT PASSWORD
  // =========================
  void changeMethod(String value) {
    method.value = value;
  }

  void setInput(String value) {
    input.value = value;
  }

  void sendCode() async {
    if (isSendingCode.value) return;

    if (input.value.trim().isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter your ${method.value}",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isSendingCode.value = true;

    await Future.delayed(const Duration(seconds: 1));

    isSendingCode.value = false;

    Get.to(() => const VerifyCodeScreen());
  }

  // =========================
  // VERIFY CODE
  // =========================
  void verifyCode(String code) async {
    if (isVerifying.value) return;

    if (code.trim().isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter verification code",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isVerifying.value = true;

    await Future.delayed(const Duration(seconds: 1));

    isVerifying.value = false;

    Get.to(() => const ResetPasswordScreen());
  }

  // =========================
  // RESET PASSWORD
  // =========================
  void resetPassword(String pass1, String pass2) async {
    if (isResetting.value) return;

    if (pass1.trim().isEmpty || pass2.trim().isEmpty) {
      Get.snackbar(
        "Error",
        "Please fill all fields",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (pass1 != pass2) {
      Get.snackbar(
        "Error",
        "Passwords do not match",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isResetting.value = true;

    await Future.delayed(const Duration(seconds: 1));

    isResetting.value = false;

    // 🔥 نجاح العملية
    Get.snackbar(
      "Success",
      "Password reset successfully",
      snackPosition: SnackPosition.BOTTOM,
    );

    // 🔥 رجوع للـ login
    Get.offAllNamed("/");
  }
}
