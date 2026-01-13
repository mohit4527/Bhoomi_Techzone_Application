import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'about_controller.dart';
import '../../core/theme.dart';

class AboutView extends GetView<AboutController> {
  const AboutView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.primaryGreen),
          onPressed: () => Get.back(),
        ),
        title: const Text('About Us'),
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Company Logo and Name
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primaryGreen.withOpacity(0.4),
                            blurRadius: 30,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Image.asset(
                        'assets/images/BhoomiLogo.jpeg',
                        fit: BoxFit.contain,
                      ),
                    ).animate().scale(
                      duration: 600.ms,
                      curve: Curves.elasticOut,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Bhoomi Techzone Pvt. Ltd.',
                      style: Theme.of(context).textTheme.displayMedium,
                      textAlign: TextAlign.center,
                    ).animate().fadeIn(duration: 600.ms, delay: 300.ms),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Welcome Section
              Text('Welcome to', style: Theme.of(context).textTheme.bodyMedium)
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 400.ms)
                  .slideX(begin: -0.2, end: 0),

              const SizedBox(height: 8),

              Text(
                    'Bhoomi Techzone Pvt. Ltd.',
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                      color: AppTheme.primaryGreen,
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 500.ms)
                  .slideX(begin: -0.2, end: 0),

              const SizedBox(height: 16),

              Text(
                'Empowering businesses in Noida & NCR with cutting-edge technology since 2021.',
                style: Theme.of(context).textTheme.bodyLarge,
              ).animate().fadeIn(duration: 600.ms, delay: 600.ms),

              const SizedBox(height: 16),

              Text(
                'We are a passionate team of technology experts dedicated to transforming businesses through innovative software solutions. Our mission is to bridge the gap between complex technology and simple, effective business solutions.',
                style: Theme.of(context).textTheme.bodyMedium,
              ).animate().fadeIn(duration: 600.ms, delay: 700.ms),

              const SizedBox(height: 30),

              // Achievements Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.2,
                ),
                itemCount: controller.achievements.length,
                itemBuilder: (context, index) {
                  final achievement = controller.achievements[index];
                  return _AchievementCard(
                    number: achievement['number'],
                    title: achievement['title'],
                    emoji: achievement['icon'],
                    delay: 800 + (index * 100),
                  );
                },
              ),

              const SizedBox(height: 30),

              // Vision & Mission
              Text(
                    'Our Vision & Mission',
                    style: Theme.of(context).textTheme.headlineMedium,
                  )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 1200.ms)
                  .slideX(begin: -0.2, end: 0),

              const SizedBox(height: 16),

              Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppTheme.primaryGreen.withOpacity(0.3),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'At Bhoomi Techzone, our vision is to become a global leader in technology innovation, delivering world-class digital solutions that empower businesses to thrive in the digital age.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'We envision a future where technology seamlessly integrates with business operations, creating unprecedented opportunities for growth and success across Noida, NCR, and beyond.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Our mission is to be the trusted technology partner for businesses of all sizes, providing cutting-edge solutions that transform ideas into digital realities.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 1300.ms)
                  .slideY(begin: 0.2, end: 0),

              const SizedBox(height: 30),

              // Our Expertise
              Text(
                    'Our Expertise',
                    style: Theme.of(context).textTheme.headlineMedium,
                  )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 1400.ms)
                  .slideX(begin: -0.2, end: 0),

              const SizedBox(height: 16),

              Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppTheme.primaryGreen.withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      'With over 4 years of experience, we have successfully delivered 480+ projects to 389+ satisfied clients across various industries. Based in Noida, Bhoomi Techzone Pvt. Ltd. partners with businesses to create custom web solutions, mobile applications, and enterprise software that drive growth.\n\nOur team of experienced developers and digital strategists combines technical expertise with creative innovation to build solutions that truly make a difference.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 1500.ms)
                  .slideY(begin: 0.2, end: 0),

              const SizedBox(height: 30),

              // Our Values
              Text(
                    'Our Core Values',
                    style: Theme.of(context).textTheme.headlineMedium,
                  )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 1600.ms)
                  .slideX(begin: -0.2, end: 0),

              const SizedBox(height: 16),

              ...List.generate(controller.values.length, (index) {
                final value = controller.values[index];
                return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppTheme.primaryGreen.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryGreen.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.star,
                              color: AppTheme.primaryGreen,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  value['title']!,
                                  style: const TextStyle(
                                    color: AppTheme.textDark,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  value['description']!,
                                  style: const TextStyle(
                                    color: AppTheme.textGrey,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: (1700 + index * 100).ms)
                    .slideX(begin: 0.2, end: 0);
              }),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _AchievementCard extends StatelessWidget {
  final String number;
  final String title;
  final String emoji;
  final int delay;

  const _AchievementCard({
    required this.number,
    required this.title,
    required this.emoji,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryGreen.withOpacity(0.2),
            AppTheme.darkGreen.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.primaryGreen.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 26)),
          const SizedBox(height: 4),
          Text(
            number,
            style: const TextStyle(
              color: AppTheme.primaryGreen,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(color: AppTheme.textGrey, fontSize: 10.5),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms, delay: delay.ms).scale();
  }
}
