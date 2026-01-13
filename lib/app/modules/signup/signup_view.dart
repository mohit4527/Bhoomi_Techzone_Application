import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'signup_controller.dart';
import '../../core/theme.dart';
import '../../core/widgets/premium_widgets.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.white,
              AppTheme.lightBg,
              AppTheme.primaryGreen.withOpacity(0.03),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),

                  // Logo with advanced premium animation and sparkle effects
                  Center(
                    child: Stack(
                      alignment: Alignment.center,
                      clipBehavior: Clip.none,
                      children: [
                        // Main Logo
                        Hero(
                              tag: 'app_logo',
                              child: Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  color: AppTheme.white,
                                  boxShadow: AppTheme.elevatedShadow,
                                ),
                                padding: const EdgeInsets.all(14),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(14),
                                  child: Image.asset(
                                    'assets/images/BhoomiLogo.jpeg',
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        decoration: BoxDecoration(
                                          gradient: AppTheme.primaryGradient,
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                        ),
                                        child: const Icon(
                                          Icons.business_center_rounded,
                                          size: 40,
                                          color: AppTheme.white,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            )
                            .animate()
                            .fadeIn(duration: 400.ms, curve: Curves.easeOut)
                            .scale(
                              duration: 700.ms,
                              begin: const Offset(0.4, 0.4),
                              end: const Offset(1, 1),
                              curve: Curves.elasticOut,
                            )
                            .rotate(
                              duration: 700.ms,
                              begin: 0.05,
                              end: 0,
                              curve: Curves.easeOutBack,
                            )
                            .then(delay: 100.ms)
                            .shimmer(
                              duration: 1200.ms,
                              color: AppTheme.primaryGreen.withOpacity(0.3),
                            )
                            .animate(
                              onPlay: (controller) =>
                                  controller.repeat(reverse: true),
                            )
                            .scaleXY(
                              duration: 2500.ms,
                              begin: 1.0,
                              end: 1.05,
                              curve: Curves.easeInOut,
                            ),

                        // Sparkle effects - Top Right
                        Positioned(
                          top: 0,
                          right: 5,
                          child:
                              Icon(
                                    Icons.auto_awesome,
                                    color: AppTheme.primaryGreen.withOpacity(
                                      0.7,
                                    ),
                                    size: 20,
                                  )
                                  .animate(
                                    onPlay: (controller) => controller.repeat(),
                                  )
                                  .fadeIn(duration: 500.ms, delay: 800.ms)
                                  .scale(
                                    duration: 1200.ms,
                                    begin: const Offset(0.3, 0.3),
                                    end: const Offset(1.3, 1.3),
                                  )
                                  .rotate(duration: 1200.ms, begin: 0, end: 0.5)
                                  .then()
                                  .fadeOut(duration: 1200.ms),
                        ),

                        // Sparkle effects - Bottom Left
                        Positioned(
                          bottom: 2,
                          left: 10,
                          child:
                              Icon(
                                    Icons.auto_awesome,
                                    color: AppTheme.primaryGreen.withOpacity(
                                      0.7,
                                    ),
                                    size: 18,
                                  )
                                  .animate(
                                    onPlay: (controller) => controller.repeat(),
                                  )
                                  .fadeIn(duration: 500.ms, delay: 1100.ms)
                                  .scale(
                                    duration: 1200.ms,
                                    begin: const Offset(0.3, 0.3),
                                    end: const Offset(1.3, 1.3),
                                  )
                                  .rotate(
                                    duration: 1200.ms,
                                    begin: 0,
                                    end: -0.5,
                                  )
                                  .then()
                                  .fadeOut(duration: 1200.ms),
                        ),

                        // Sparkle effects - Top Left
                        Positioned(
                          top: 5,
                          left: 2,
                          child:
                              Icon(
                                    Icons.stars_rounded,
                                    color: AppTheme.primaryGreen.withOpacity(
                                      0.6,
                                    ),
                                    size: 16,
                                  )
                                  .animate(
                                    onPlay: (controller) => controller.repeat(),
                                  )
                                  .fadeIn(duration: 500.ms, delay: 1400.ms)
                                  .scale(
                                    duration: 1400.ms,
                                    begin: const Offset(0.3, 0.3),
                                    end: const Offset(1.2, 1.2),
                                  )
                                  .then()
                                  .fadeOut(duration: 1400.ms),
                        ),

                        // Sparkle effects - Bottom Right
                        Positioned(
                          bottom: 0,
                          right: 15,
                          child:
                              Icon(
                                    Icons.stars_rounded,
                                    color: AppTheme.primaryGreen.withOpacity(
                                      0.6,
                                    ),
                                    size: 14,
                                  )
                                  .animate(
                                    onPlay: (controller) => controller.repeat(),
                                  )
                                  .fadeIn(duration: 500.ms, delay: 1700.ms)
                                  .scale(
                                    duration: 1400.ms,
                                    begin: const Offset(0.3, 0.3),
                                    end: const Offset(1.2, 1.2),
                                  )
                                  .then()
                                  .fadeOut(duration: 1400.ms),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Create Account text
                  Text(
                        'Create Account',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineMedium!
                            .copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textDark,
                            ),
                      )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 200.ms)
                      .slideY(begin: 0.3, end: 0),

                  const SizedBox(height: 8),

                  Text(
                        'Join Bhoomi Techzone today',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: AppTheme.textGrey,
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 400.ms)
                      .slideY(begin: 0.3, end: 0),

                  const SizedBox(height: 32),

                  // Name TextField with animation
                  PremiumTextField(
                        label: 'Full Name',
                        hint: 'Enter your full name',
                        controller: controller.nameController,
                        prefixIcon: Icons.person_outline,
                        keyboardType: TextInputType.name,
                        validator: controller.validateName,
                      )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 600.ms)
                      .slideY(begin: 0.3, end: 0),

                  const SizedBox(height: 20),

                  // Email TextField with animation
                  PremiumTextField(
                        label: 'Email Address',
                        hint: 'Enter your email',
                        controller: controller.emailController,
                        prefixIcon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        validator: controller.validateEmail,
                      )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 800.ms)
                      .slideY(begin: 0.3, end: 0),

                  const SizedBox(height: 20),

                  // Phone TextField with animation
                  PremiumTextField(
                        label: 'Phone Number',
                        hint: 'Enter your phone number',
                        controller: controller.phoneController,
                        prefixIcon: Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                        validator: controller.validatePhone,
                      )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 1000.ms)
                      .slideY(begin: 0.3, end: 0),

                  const SizedBox(height: 20),

                  // Password TextField with animation
                  Obx(
                        () => PremiumTextField(
                          label: 'Password',
                          hint: 'Create a password',
                          controller: controller.passwordController,
                          prefixIcon: Icons.lock_outline,
                          obscureText: !controller.isPasswordVisible.value,
                          suffixIcon: controller.isPasswordVisible.value
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          onSuffixTap: controller.togglePasswordVisibility,
                          validator: controller.validatePassword,
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 1200.ms)
                      .slideY(begin: 0.3, end: 0),

                  const SizedBox(height: 20),

                  // Confirm Password TextField with animation
                  Obx(
                        () => PremiumTextField(
                          label: 'Confirm Password',
                          hint: 'Re-enter your password',
                          controller: controller.confirmPasswordController,
                          prefixIcon: Icons.lock_outline,
                          obscureText:
                              !controller.isConfirmPasswordVisible.value,
                          suffixIcon: controller.isConfirmPasswordVisible.value
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          onSuffixTap:
                              controller.toggleConfirmPasswordVisibility,
                          validator: controller.validateConfirmPassword,
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 1400.ms)
                      .slideY(begin: 0.3, end: 0),

                  const SizedBox(height: 20),

                  // Terms and Conditions Checkbox
                  Obx(
                    () => Row(
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: Checkbox(
                            value: controller.acceptTerms.value,
                            onChanged: (value) => controller.toggleTerms(),
                            activeColor: AppTheme.primaryGreen,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Wrap(
                            children: [
                              Text(
                                'I agree to the ',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              Text(
                                'Terms & Conditions',
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .copyWith(
                                      color: AppTheme.primaryGreen,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              Text(
                                ' and ',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              Text(
                                'Privacy Policy',
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .copyWith(
                                      color: AppTheme.primaryGreen,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 600.ms, delay: 1600.ms),

                  const SizedBox(height: 32),

                  // Signup Button
                  Obx(
                        () => PremiumButton(
                          text: 'Sign Up',
                          onPressed: controller.signup,
                          isLoading: controller.isLoading.value,
                          icon: Icons.person_add_rounded,
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 1800.ms)
                      .slideY(begin: 0.3, end: 0)
                      .shimmer(delay: 2100.ms, duration: 1200.ms),

                  const SizedBox(height: 24),

                  // Divider with "Or continue with"
                  Row(
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'Or continue with',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ).animate().fadeIn(duration: 600.ms, delay: 2000.ms),

                  const SizedBox(height: 24),

                  // Social Signup Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: _SocialButton(
                          icon: Icons.g_mobiledata_rounded,
                          label: 'Google',
                          onPressed: controller.signupWithGoogle,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _SocialButton(
                          icon: Icons.apple_rounded,
                          label: 'Apple',
                          onPressed: controller.signupWithApple,
                        ),
                      ),
                    ],
                  ).animate().fadeIn(duration: 600.ms, delay: 2200.ms),

                  const SizedBox(height: 32),

                  // Login Link
                  Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Already have an account? ",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        TextButton(
                          onPressed: controller.goToLogin,
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: const Size(0, 0),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            'Sign In',
                            style: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(
                                  color: AppTheme.primaryGreen,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 600.ms, delay: 2400.ms),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Social signup button widget
class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        side: const BorderSide(color: AppTheme.borderLight, width: 1.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 24, color: AppTheme.textDark),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.textDark,
            ),
          ),
        ],
      ),
    );
  }
}
