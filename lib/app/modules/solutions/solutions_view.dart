import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'solutions_controller.dart';
import '../../core/theme.dart';

class SolutionsView extends GetView<SolutionsController> {
  const SolutionsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.primaryGreen),
          onPressed: () => Get.back(),
        ),
        title: const Text('Our Solutions'),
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
              // Header
              Text(
                'Comprehensive IT Solutions',
                style: Theme.of(context).textTheme.displayMedium,
              ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2, end: 0),

              const SizedBox(height: 8),

              Text(
                    'Empowering businesses with cutting-edge technology solutions',
                    style: Theme.of(context).textTheme.bodyMedium,
                  )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 200.ms)
                  .slideX(begin: -0.2, end: 0),

              const SizedBox(height: 30),

              // Development Solutions
              _SectionHeader(title: 'Development', icon: Icons.code)
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 400.ms)
                  .slideX(begin: -0.2, end: 0),

              const SizedBox(height: 16),

              ...List.generate(
                controller.developmentSolutions.length,
                (index) => _SolutionCard(
                  title: controller.developmentSolutions[index]['title'],
                  emoji: controller.developmentSolutions[index]['icon'],
                  description:
                      controller.developmentSolutions[index]['description'],
                  delay: 500 + (index * 100),
                ),
              ),

              const SizedBox(height: 30),

              // Digital Marketing Solutions
              _SectionHeader(
                    title: 'Digital Marketing',
                    icon: Icons.trending_up,
                  )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 900.ms)
                  .slideX(begin: -0.2, end: 0),

              const SizedBox(height: 16),

              ...List.generate(
                controller.marketingSolutions.length,
                (index) => _SolutionCard(
                  title: controller.marketingSolutions[index]['title'],
                  emoji: controller.marketingSolutions[index]['icon'],
                  description:
                      controller.marketingSolutions[index]['description'],
                  delay: 1000 + (index * 100),
                ),
              ),

              const SizedBox(height: 30),

              // Support & Consulting Solutions
              _SectionHeader(
                    title: 'Support & Consulting',
                    icon: Icons.support_agent,
                  )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 1400.ms)
                  .slideX(begin: -0.2, end: 0),

              const SizedBox(height: 16),

              ...List.generate(
                controller.supportSolutions.length,
                (index) => _SolutionCard(
                  title: controller.supportSolutions[index]['title'],
                  emoji: controller.supportSolutions[index]['icon'],
                  description:
                      controller.supportSolutions[index]['description'],
                  delay: 1500 + (index * 100),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;

  const _SectionHeader({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            AppTheme.primaryGreen.withOpacity(0.3),
            AppTheme.darkGreen.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.primaryGreen.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primaryGreen, size: 28),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.textDark,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _SolutionCard extends StatelessWidget {
  final String title;
  final String emoji;
  final String description;
  final int delay;

  const _SolutionCard({
    required this.title,
    required this.emoji,
    required this.description,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppTheme.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.primaryGreen.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.primaryGreen.withOpacity(0.3),
                      AppTheme.darkGreen.withOpacity(0.2),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(emoji, style: const TextStyle(fontSize: 28)),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppTheme.textDark,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      style: const TextStyle(
                        color: AppTheme.textGrey,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: AppTheme.primaryGreen,
                size: 16,
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(duration: 600.ms, delay: delay.ms)
        .slideX(begin: 0.2, end: 0);
  }
}
