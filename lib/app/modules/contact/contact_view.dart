import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'contact_controller.dart';
import '../../core/theme.dart';

class ContactView extends GetView<ContactController> {
  const ContactView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.primaryGreen),
          onPressed: () => Get.back(),
        ),
        title: const Text('Contact Us'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFFFF), Color(0xFFF8F9FA)],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Text(
                      'Get In Touch',
                      style: Theme.of(context).textTheme.displayMedium,
                    )
                    .animate()
                    .fadeIn(duration: 600.ms)
                    .slideX(begin: -0.2, end: 0),

                const SizedBox(height: 8),

                Text(
                      'We\'d love to hear from you. Send us a message and we\'ll respond as soon as possible.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: 200.ms)
                    .slideX(begin: -0.2, end: 0),

                const SizedBox(height: 30),

                // Contact Information Cards
                _ContactInfoCard(
                  icon: Icons.phone,
                  title: 'Call Us',
                  info: '+91 8130787194',
                  delay: 400,
                ),

                _ContactInfoCard(
                  icon: Icons.alternate_email,
                  title: 'Email Us',
                  info: 'info@bhoomitechzone.in',
                  delay: 500,
                ),

                _ContactInfoCard(
                  icon: Icons.location_on,
                  title: 'Address (India)',
                  info: 'A-43, A Block, Sector 63, Noida, Uttar Pradesh 201301',
                  delay: 600,
                ),

                _ContactInfoCard(
                  icon: Icons.location_on,
                  title: 'Address (USA)',
                  info:
                      '15442 Ventura Blvd. Ste 201-1736, Sherman Oaks, CA 91403',
                  delay: 700,
                ),

                const SizedBox(height: 30),

                // Contact Form
                Text(
                      'Send us a Message',
                      style: Theme.of(context).textTheme.headlineMedium,
                    )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: 800.ms)
                    .slideX(begin: -0.2, end: 0),

                const SizedBox(height: 16),

                // Name Field
                TextFormField(
                      controller: controller.nameController,
                      validator: controller.validateName,
                      style: const TextStyle(color: AppTheme.textDark),
                      decoration: const InputDecoration(
                        labelText: 'Full Name',
                        hintText: 'Enter your full name',
                        prefixIcon: Icon(
                          Icons.person_outline,
                          color: AppTheme.primaryGreen,
                        ),
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: 900.ms)
                    .slideY(begin: 0.2, end: 0),

                const SizedBox(height: 16),

                // Email Field
                TextFormField(
                      controller: controller.emailController,
                      validator: controller.validateEmail,
                      keyboardType: TextInputType.emailAddress,
                      style: const TextStyle(color: AppTheme.textDark),
                      decoration: const InputDecoration(
                        labelText: 'Email Address',
                        hintText: 'Enter your email',
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          color: AppTheme.primaryGreen,
                        ),
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: 1000.ms)
                    .slideY(begin: 0.2, end: 0),

                const SizedBox(height: 16),

                // Phone Field
                TextFormField(
                      controller: controller.phoneController,
                      validator: controller.validatePhone,
                      keyboardType: TextInputType.phone,
                      style: const TextStyle(color: AppTheme.textDark),
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        hintText: 'Enter your phone number',
                        prefixIcon: Icon(
                          Icons.phone_outlined,
                          color: AppTheme.primaryGreen,
                        ),
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: 1100.ms)
                    .slideY(begin: 0.2, end: 0),

                const SizedBox(height: 16),

                // Message Field
                TextFormField(
                      controller: controller.messageController,
                      validator: controller.validateMessage,
                      maxLines: 5,
                      style: const TextStyle(color: AppTheme.textDark),
                      decoration: const InputDecoration(
                        labelText: 'Message',
                        hintText: 'Enter your message',
                        prefixIcon: Icon(
                          Icons.message_outlined,
                          color: AppTheme.primaryGreen,
                        ),
                        alignLabelWithHint: true,
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: 1200.ms)
                    .slideY(begin: 0.2, end: 0),

                const SizedBox(height: 24),

                // Submit Button
                Obx(
                      () => SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: controller.isLoading.value
                              ? null
                              : controller.submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primaryGreen,
                            disabledBackgroundColor: AppTheme.primaryGreen
                                .withOpacity(0.6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 8,
                            shadowColor: AppTheme.primaryGreen.withOpacity(0.5),
                          ),
                          child: controller.isLoading.value
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : const Text(
                                  'SEND MESSAGE',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                        ),
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: 1300.ms)
                    .slideY(begin: 0.2, end: 0)
                    .shimmer(delay: 1800.ms, duration: 1200.ms),

                const SizedBox(height: 30),

                // Business Hours
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.primaryGreen.withOpacity(0.2),
                        AppTheme.darkGreen.withOpacity(0.1),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppTheme.primaryGreen.withOpacity(0.3),
                    ),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.access_time,
                        color: AppTheme.primaryGreen,
                        size: 32,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Business Hours',
                        style: TextStyle(
                          color: AppTheme.textDark,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Monday - Saturday: 9:00 AM - 7:00 PM',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Sunday: Closed',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 600.ms, delay: 1400.ms).scale(),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String info;
  final int delay;

  const _ContactInfoCard({
    required this.icon,
    required this.title,
    required this.info,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.primaryGreen.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.primaryGreen.withOpacity(0.3),
                      AppTheme.darkGreen.withOpacity(0.2),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: AppTheme.primaryGreen, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppTheme.textGrey,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      info,
                      style: const TextStyle(
                        color: AppTheme.textDark,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(duration: 600.ms, delay: delay.ms)
        .slideX(begin: -0.2, end: 0);
  }
}
