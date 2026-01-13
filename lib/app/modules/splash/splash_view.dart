import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'splash_controller.dart';
import '../../core/theme.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(SplashController());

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
              AppTheme.primaryGreen.withOpacity(0.05),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // Premium Logo Animation with Multiple Advanced Effects
              Stack(
                alignment: Alignment.center,
                children: [
                  // Animated particles ring 1
                  Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppTheme.primaryGreen.withOpacity(0.15),
                            width: 2,
                          ),
                        ),
                      )
                      .animate(
                        onPlay: (controller) =>
                            controller.repeat(reverse: true),
                      )
                      .fadeIn(duration: 600.ms, delay: 400.ms)
                      .scale(
                        duration: 3000.ms,
                        begin: const Offset(0.9, 0.9),
                        end: const Offset(1.15, 1.15),
                        curve: Curves.easeInOut,
                      )
                      .rotate(duration: 20000.ms, begin: 0, end: 1),

                  // Animated particles ring 2
                  Container(
                        width: 180,
                        height: 180,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppTheme.primaryGreen.withOpacity(0.1),
                            width: 1.5,
                          ),
                        ),
                      )
                      .animate(
                        onPlay: (controller) =>
                            controller.repeat(reverse: true),
                      )
                      .fadeIn(duration: 600.ms, delay: 500.ms)
                      .scale(
                        duration: 2800.ms,
                        begin: const Offset(0.85, 0.85),
                        end: const Offset(1.1, 1.1),
                        curve: Curves.easeInOut,
                      )
                      .rotate(duration: 15000.ms, begin: 0, end: -1),

                  // Outer glow ring with gradient
                  Container(
                        width: 160,
                        height: 160,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              AppTheme.primaryGreen.withOpacity(0.0),
                              AppTheme.primaryGreen.withOpacity(0.25),
                            ],
                          ),
                        ),
                      )
                      .animate(
                        onPlay: (controller) =>
                            controller.repeat(reverse: true),
                      )
                      .fadeIn(duration: 800.ms, delay: 600.ms)
                      .scale(
                        duration: 2200.ms,
                        begin: const Offset(0.8, 0.8),
                        end: const Offset(1.15, 1.15),
                        curve: Curves.easeInOut,
                      ),

                  // Main Logo with Hero animation
                  Hero(
                        tag: 'app_logo',
                        child: Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(32),
                            color: AppTheme.white,
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.primaryGreen.withOpacity(0.3),
                                blurRadius: 40,
                                spreadRadius: 0,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(16),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              'assets/images/BhoomiLogo.jpeg',
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    gradient: AppTheme.primaryGradient,
                                  ),
                                  child: const Center(
                                    child: Icon(
                                      Icons.business_center_rounded,
                                      size: 50,
                                      color: AppTheme.white,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 600.ms, curve: Curves.easeOut)
                      .scale(
                        duration: 1400.ms,
                        begin: const Offset(0.0, 0.0),
                        end: const Offset(1, 1),
                        curve: Curves.elasticOut,
                      )
                      .rotate(
                        duration: 1400.ms,
                        begin: -0.3,
                        end: 0,
                        curve: Curves.easeOutBack,
                      )
                      .slideY(
                        duration: 1200.ms,
                        begin: -0.5,
                        end: 0,
                        curve: Curves.easeOutCubic,
                      )
                      .then(delay: 200.ms)
                      .shimmer(
                        duration: 2500.ms,
                        color: AppTheme.primaryGreen.withOpacity(0.7),
                      )
                      .shake(hz: 1, curve: Curves.easeInOut)
                      .then()
                      .animate(
                        onPlay: (controller) =>
                            controller.repeat(reverse: true),
                      )
                      .scaleXY(
                        duration: 2500.ms,
                        begin: 1.0,
                        end: 1.05,
                        curve: Curves.easeInOut,
                      )
                      .boxShadow(
                        begin: BoxShadow(
                          color: AppTheme.primaryGreen.withOpacity(0.3),
                          blurRadius: 40,
                          spreadRadius: 0,
                          offset: const Offset(0, 10),
                        ),
                        end: BoxShadow(
                          color: AppTheme.primaryGreen.withOpacity(0.7),
                          blurRadius: 70,
                          spreadRadius: 10,
                          offset: const Offset(0, 20),
                        ),
                        curve: Curves.easeInOut,
                      ),

                  // Sparkle effects - Top Right
                  Positioned(
                    top: 5,
                    right: 15,
                    child:
                        Icon(
                              Icons.auto_awesome,
                              color: AppTheme.primaryGreen.withOpacity(0.7),
                              size: 28,
                            )
                            .animate(
                              onPlay: (controller) => controller.repeat(),
                            )
                            .fadeIn(duration: 500.ms, delay: 1000.ms)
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
                    bottom: 10,
                    left: 20,
                    child:
                        Icon(
                              Icons.auto_awesome,
                              color: AppTheme.primaryGreen.withOpacity(0.7),
                              size: 24,
                            )
                            .animate(
                              onPlay: (controller) => controller.repeat(),
                            )
                            .fadeIn(duration: 500.ms, delay: 1300.ms)
                            .scale(
                              duration: 1200.ms,
                              begin: const Offset(0.3, 0.3),
                              end: const Offset(1.3, 1.3),
                            )
                            .rotate(duration: 1200.ms, begin: 0, end: -0.5)
                            .then()
                            .fadeOut(duration: 1200.ms),
                  ),

                  // Sparkle effects - Top Left
                  Positioned(
                    top: 15,
                    left: 10,
                    child:
                        Icon(
                              Icons.stars_rounded,
                              color: AppTheme.primaryGreen.withOpacity(0.6),
                              size: 20,
                            )
                            .animate(
                              onPlay: (controller) => controller.repeat(),
                            )
                            .fadeIn(duration: 500.ms, delay: 1600.ms)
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
                    bottom: 5,
                    right: 25,
                    child:
                        Icon(
                              Icons.stars_rounded,
                              color: AppTheme.primaryGreen.withOpacity(0.6),
                              size: 18,
                            )
                            .animate(
                              onPlay: (controller) => controller.repeat(),
                            )
                            .fadeIn(duration: 500.ms, delay: 1900.ms)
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

              const SizedBox(height: 50),

              // Company Name with elegant typography and animations
              Text(
                    'BHOOMI',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      color: AppTheme.textDark,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 10,
                    ),
                  )
                  .animate()
                  .fadeIn(
                    duration: 800.ms,
                    delay: 500.ms,
                    curve: Curves.easeOut,
                  )
                  .slideY(begin: 0.5, end: 0, curve: Curves.easeOutCubic)
                  .then(delay: 200.ms)
                  .shimmer(
                    duration: 2000.ms,
                    color: AppTheme.primaryGreen.withOpacity(0.5),
                  )
                  .animate(
                    onPlay: (controller) => controller.repeat(reverse: true),
                  )
                  .effect(duration: 3000.ms),

              const SizedBox(height: 12),

              Text(
                    'TECHZONE PVT. LTD.',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppTheme.primaryGreen,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 4,
                    ),
                  )
                  .animate()
                  .fadeIn(
                    duration: 800.ms,
                    delay: 700.ms,
                    curve: Curves.easeOut,
                  )
                  .slideY(begin: 0.5, end: 0, curve: Curves.easeOutCubic)
                  .then(delay: 300.ms)
                  .shimmer(
                    duration: 2000.ms,
                    color: AppTheme.primaryGreen.withOpacity(0.6),
                  ),

              const SizedBox(height: 20),

              Container(
                    height: 3,
                    width: 100,
                    decoration: BoxDecoration(
                      gradient: AppTheme.primaryGradient,
                      borderRadius: BorderRadius.circular(2),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryGreen.withOpacity(0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 900.ms)
                  .scaleX(
                    duration: 1000.ms,
                    delay: 900.ms,
                    begin: 0,
                    end: 1,
                    curve: Curves.easeOutCubic,
                  )
                  .then()
                  .animate(
                    onPlay: (controller) => controller.repeat(reverse: true),
                  )
                  .scaleX(
                    duration: 2500.ms,
                    begin: 1.0,
                    end: 1.3,
                    curve: Curves.easeInOut,
                  )
                  .shimmer(
                    duration: 2500.ms,
                    color: AppTheme.primaryGreen.withOpacity(0.5),
                  ),

              const SizedBox(height: 24),

              Text(
                    'Innovating Technology Solutions',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      letterSpacing: 2,
                      color: AppTheme.textGrey,
                      fontWeight: FontWeight.w500,
                    ),
                  )
                  .animate()
                  .fadeIn(
                    duration: 800.ms,
                    delay: 1100.ms,
                    curve: Curves.easeOut,
                  )
                  .slideY(begin: 0.4, end: 0, curve: Curves.easeOutCubic)
                  .then(delay: 500.ms)
                  .shimmer(
                    duration: 2500.ms,
                    color: AppTheme.primaryGreen.withOpacity(0.3),
                  ),

              const Spacer(),

              // Loading indicator
              Column(
                children: [
                  SizedBox(
                        width: 40,
                        height: 40,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppTheme.primaryGreen,
                          ),
                        ),
                      )
                      .animate(onPlay: (controller) => controller.repeat())
                      .fadeIn(duration: 600.ms, delay: 1200.ms)
                      .scale(
                        duration: 1000.ms,
                        begin: const Offset(0.8, 0.8),
                        curve: Curves.easeInOut,
                      )
                      .then()
                      .scale(
                        duration: 1000.ms,
                        end: const Offset(0.8, 0.8),
                        curve: Curves.easeInOut,
                      ),

                  const SizedBox(height: 16),

                  Text(
                        'Loading...',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.textLight,
                        ),
                      )
                      .animate(onPlay: (controller) => controller.repeat())
                      .fadeIn(duration: 800.ms)
                      .then()
                      .fadeOut(duration: 800.ms),
                ],
              ),

              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}
