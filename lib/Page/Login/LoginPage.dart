import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nebeng/Page/Login/Controller.dart';
import 'package:nebeng/Widget/Login/LoginButton.dart';
import 'package:nebeng/Widget/Login/LoginText.dart';
import 'package:nebeng/Widget/Login/Logintextfield.dart';


class LoginPage extends GetView<LoginController> {
  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              
              // Ilustrasi Mobil
              Center(
                child: Image.asset(
                  'assets/car_illustration.png',
                  height: 200,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.directions_car,
                        size: 100,
                        color: Colors.blue.shade300,
                      ),
                    );
                  },
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Title
              const LoginText(
                text: 'Selamat Data di Nebeng',
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              
              const SizedBox(height: 8),
              
              // Subtitle
              LoginText(
                text: 'Login atau daftar sekarang untuk menikmati semua fitur yang tersedia di aplikasi Nebeng',
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
              
              const SizedBox(height: 32),
              
              // Email Field
              const LoginText(
                text: 'Email',
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              const SizedBox(height: 8),
              LoginTextField(
                controller: controller.emailController,
                hintText: 'Masukkan Email',
                prefixIcon: Icon(Icons.email_outlined, color: Colors.grey.shade400),
              ),
              
              const SizedBox(height: 16),
              
              // Password Field
              const LoginText(
                text: 'Password Akun',
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              const SizedBox(height: 8),
              Obx(() => LoginTextField(
                controller: controller.passwordController,
                hintText: 'Masukkan Password',
                obscureText: !controller.isPasswordVisible.value,
                prefixIcon: Icon(Icons.lock_outline, color: Colors.grey.shade400),
                suffixIcon: Icon(
                  controller.isPasswordVisible.value
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: Colors.grey.shade400,
                ),
                onSuffixIconPressed: controller.togglePasswordVisibility,
              )),
              
              const SizedBox(height: 12),
              
              // Remember Me & Forgot Password
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Obx(() => Checkbox(
                        value: controller.rememberMe.value,
                        onChanged: controller.toggleRememberMe,
                        activeColor: const Color(0xFF1E1B4B),
                      )),
                      const LoginText(
                        text: 'Ingat Saya',
                        fontSize: 14,
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: controller.forgotPassword,
                    child: const LoginText(
                      text: 'Lupa Password ?',
                      fontSize: 14,
                      color: Color(0xFF4F46E5),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),
              
              // Login Button
              Obx(() => LoginButton(
                text: 'Log In',
                onPressed: controller.login,
                isLoading: controller.isLoading.value,
              )),
              
              const SizedBox(height: 16),
              
              // Register Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const LoginText(
                    text: 'Tidak Memiliki Akun? ',
                    fontSize: 14,
                  ),
                  TextButton(
                    onPressed: controller.goToRegister,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 0),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const LoginText(
                      text: 'Register Sekarang',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF4F46E5),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),
              
              // Divider
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey.shade300)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: LoginText(
                      text: 'Or Continue with',
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  Expanded(child: Divider(color: Colors.grey.shade300)),
                ],
              ),
              
              const SizedBox(height: 24),
              
              // Google Sign In Button
              Obx(() => LoginButton(
                text: 'Sign In With Google Account',
                onPressed: controller.signInWithGoogle,
                backgroundColor: Colors.white,
                textColor: Colors.black87,
                isLoading: controller.isLoading.value,
                icon: Image.asset(
                  'assets/google_icon.png',
                  height: 24,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.g_mobiledata, size: 24);
                  },
                ),
              )),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}