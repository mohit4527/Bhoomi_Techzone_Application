import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'home_controller.dart';
import '../../core/theme.dart';
import '../../routes/app_pages.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightBg,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: Container(
          decoration: BoxDecoration(
            color: AppTheme.white,
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryGreen.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  // Logo
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryGreen.withOpacity(0.2),
                          blurRadius: 8,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        'assets/images/BhoomiLogo.jpeg',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ).animate().fadeIn(duration: 500.ms).scale(),

                  const SizedBox(width: 12),

                  // Title
                  Expanded(
                    child:
                        Text(
                              'Bhoomi Techzone',
                              style: Theme.of(context).textTheme.titleLarge,
                              overflow: TextOverflow.ellipsis,
                            )
                            .animate()
                            .fadeIn(duration: 500.ms, delay: 100.ms)
                            .slideX(begin: -0.2, end: 0),
                  ),

                  // Notification icon with badge
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: AppTheme.primaryGreen.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.notifications_outlined,
                            color: AppTheme.primaryGreen,
                          ),
                          onPressed: () {},
                        ),
                      ),
                      Positioned(
                        right: 8,
                        top: 8,
                        child:
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: AppTheme.error,
                                shape: BoxShape.circle,
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 16,
                                minHeight: 16,
                              ),
                              child: const Text(
                                '3',
                                style: TextStyle(
                                  color: AppTheme.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ).animate().scale(
                              duration: 300.ms,
                              delay: 500.ms,
                              curve: Curves.elasticOut,
                            ),
                      ),
                    ],
                  ).animate().fadeIn(duration: 500.ms, delay: 200.ms),

                  const SizedBox(width: 8),

                  // Profile icon
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.primaryGreen.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.person_outline_rounded,
                        color: AppTheme.primaryGreen,
                      ),
                      onPressed: () {},
                    ),
                  ).animate().fadeIn(duration: 500.ms, delay: 300.ms).scale(),
                ],
              ),
            ),
          ),
        ),
      ),
      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value,
          children: const [
            _HomeTab(),
            _ServicesTab(),
            _ProjectsTab(),
            _ProfileTab(),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => Container(
          decoration: BoxDecoration(
            color: AppTheme.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryGreen.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            child: BottomNavigationBar(
              currentIndex: controller.selectedIndex.value,
              onTap: controller.changeTab,
              backgroundColor: Colors.transparent,
              selectedItemColor: AppTheme.primaryGreen,
              unselectedItemColor: AppTheme.textGrey,
              type: BottomNavigationBarType.fixed,
              elevation: 0,
              selectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
              unselectedLabelStyle: const TextStyle(fontSize: 11),
              items: [
                BottomNavigationBarItem(
                  icon: _buildNavIcon(Icons.home_outlined, 0),
                  activeIcon: _buildNavIcon(Icons.home_rounded, 0),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: _buildNavIcon(Icons.business_center_outlined, 1),
                  activeIcon: _buildNavIcon(Icons.business_center_rounded, 1),
                  label: 'Services',
                ),
                BottomNavigationBarItem(
                  icon: _buildNavIcon(Icons.work_outline_rounded, 2),
                  activeIcon: _buildNavIcon(Icons.work_rounded, 2),
                  label: 'Projects',
                ),
                BottomNavigationBarItem(
                  icon: _buildNavIcon(Icons.person_outline_rounded, 3),
                  activeIcon: _buildNavIcon(Icons.person_rounded, 3),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton:
          FloatingActionButton(
                onPressed: () => Get.toNamed(Routes.CONTACT),
                backgroundColor: AppTheme.primaryGreen,
                child: const Icon(Icons.chat_bubble_outline_rounded),
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 800.ms)
              .scale(duration: 400.ms, curve: Curves.elasticOut),
    );
  }

  Widget _buildNavIcon(IconData icon, int index) {
    return GetBuilder<HomeController>(
      builder: (controller) {
        final isSelected = controller.selectedIndex.value == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          padding: EdgeInsets.all(isSelected ? 8 : 4),
          decoration: BoxDecoration(
            color: isSelected
                ? AppTheme.primaryGreen.withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: isSelected ? 28 : 24),
        );
      },
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFFFFF), Color(0xFFF0FDF4), Color(0xFFE8F5F1)],
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IT Image Carousel Slider with Text Overlay
            LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final height = width * 0.6; // Responsive height

                return CarouselSlider(
                  options: CarouselOptions(
                    height: height.clamp(200, 280),
                    autoPlay: true,
                    autoPlayInterval: const Duration(seconds: 3),
                    autoPlayAnimationDuration: const Duration(
                      milliseconds: 800,
                    ),
                    autoPlayCurve: Curves.fastOutSlowIn,
                    enlargeCenterPage: false,
                    viewportFraction: 1.0,
                  ),
                  items:
                      [
                        'https://images.unsplash.com/photo-1518770660439-4636190af475?w=800',
                        'https://images.unsplash.com/photo-1504639725590-34d0984388bd?w=800',
                        'https://images.unsplash.com/photo-1488590528505-98d2b5aba04b?w=800',
                        'https://images.unsplash.com/photo-1461749280684-dccba630e2f6?w=800',
                        'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?w=800',
                      ].map((imageUrl) {
                        return Builder(
                          builder: (BuildContext context) {
                            final screenWidth = MediaQuery.of(
                              context,
                            ).size.width;
                            final isSmallScreen = screenWidth < 360;

                            return Container(
                              width: screenWidth,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppTheme.primaryGreen.withOpacity(
                                      0.2,
                                    ),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: CachedNetworkImage(
                                      imageUrl: imageUrl,
                                      width: double.infinity,
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) => Container(
                                        color: AppTheme.lightBg,
                                        child: const Center(
                                          child: CircularProgressIndicator(
                                            color: AppTheme.primaryGreen,
                                          ),
                                        ),
                                      ),
                                      errorWidget: (context, url, error) =>
                                          Container(
                                            color: AppTheme.lightBg,
                                            child: const Icon(
                                              Icons.computer,
                                              size: 50,
                                              color: AppTheme.primaryGreen,
                                            ),
                                          ),
                                    ),
                                  ),
                                  // Gradient overlay
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Colors.black.withOpacity(0.3),
                                          Colors.black.withOpacity(0.7),
                                        ],
                                      ),
                                    ),
                                  ),
                                  // Welcome Text
                                  Positioned(
                                    bottom: isSmallScreen ? 16 : 24,
                                    left: 16,
                                    right: 16,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'Providing Best IT Solutions For',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: isSmallScreen ? 16 : 20,
                                            fontWeight: FontWeight.w600,
                                            height: 1.2,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(height: isSmallScreen ? 4 : 6),
                                        Text(
                                          'Brighter Future',
                                          style: TextStyle(
                                            color: AppTheme.primaryGreen,
                                            fontSize: isSmallScreen ? 20 : 24,
                                            fontWeight: FontWeight.bold,
                                            height: 1.2,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(
                                          height: isSmallScreen ? 6 : 10,
                                        ),
                                        Text(
                                          'Innovative digital solutions to transform your business with cutting-edge technology.',
                                          style: TextStyle(
                                            color: Colors.white70,
                                            fontSize: isSmallScreen ? 11 : 12,
                                            height: 1.3,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(
                                          height: isSmallScreen ? 10 : 14,
                                        ),
                                        ElevatedButton(
                                          onPressed: () =>
                                              Get.toNamed(Routes.SERVICES),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                AppTheme.primaryGreen,
                                            foregroundColor: Colors.white,
                                            padding: EdgeInsets.symmetric(
                                              horizontal: isSmallScreen
                                                  ? 18
                                                  : 22,
                                              vertical: isSmallScreen ? 10 : 12,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            elevation: 0,
                                          ),
                                          child: Text(
                                            'Learn More',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: isSmallScreen ? 12 : 13,
                                              letterSpacing: 0.5,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      }).toList(),
                );
              },
            ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0),

            const SizedBox(height: 30),

            // Our Impact heading
            Text(
                  'Our Impact',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                )
                .animate()
                .fadeIn(duration: 600.ms, delay: 300.ms)
                .slideX(begin: -0.2, end: 0),

            const SizedBox(height: 16),

            // Stats section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppTheme.primaryGreen.withOpacity(0.1),
                    Colors.white,
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.primaryGreen.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: _CompactStatCard(
                      title: '1403',
                      subtitle: 'Clients',
                      icon: Icons.business,
                    ).animate().fadeIn(duration: 500.ms, delay: 400.ms).scale(),
                  ),
                  Container(
                    width: 1,
                    height: 50,
                    color: AppTheme.primaryGreen.withOpacity(0.2),
                  ),
                  Expanded(
                    child: _CompactStatCard(
                      title: '1403',
                      subtitle: 'Projects',
                      icon: Icons.code,
                    ).animate().fadeIn(duration: 500.ms, delay: 500.ms).scale(),
                  ),
                  Container(
                    width: 1,
                    height: 50,
                    color: AppTheme.primaryGreen.withOpacity(0.2),
                  ),
                  Expanded(
                    child: _CompactStatCard(
                      title: '1403',
                      subtitle: 'Team',
                      icon: Icons.people,
                    ).animate().fadeIn(duration: 500.ms, delay: 600.ms).scale(),
                  ),
                  Container(
                    width: 1,
                    height: 50,
                    color: AppTheme.primaryGreen.withOpacity(0.2),
                  ),
                  Expanded(
                    child: _CompactStatCard(
                      title: '1403',
                      subtitle: 'Services',
                      icon: Icons.computer,
                    ).animate().fadeIn(duration: 500.ms, delay: 700.ms).scale(),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms, delay: 300.ms),

            const SizedBox(height: 30),

            // Quick actions section header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Our Best Services',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                TextButton(
                  onPressed: () => Get.toNamed(Routes.SERVICES),
                  child: Row(
                    children: [
                      Text(
                        'More Services',
                        style: TextStyle(
                          color: AppTheme.primaryGreen,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward,
                        color: AppTheme.primaryGreen,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ],
            ).animate().fadeIn(duration: 600.ms, delay: 800.ms),

            const SizedBox(height: 20),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.9,
              children: [
                _ActionCard(
                      icon: Icons.phone,
                      title: 'Contact',
                      onTap: () => Get.toNamed(Routes.CONTACT),
                    )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 900.ms)
                    .scale(
                      begin: const Offset(0.85, 0.85),
                      end: const Offset(1.0, 1.0),
                      curve: Curves.easeOut,
                    ),
                _ActionCard(
                      icon: Icons.info,
                      title: 'About',
                      onTap: () => Get.toNamed(Routes.ABOUT),
                    )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 950.ms)
                    .scale(
                      begin: const Offset(0.85, 0.85),
                      end: const Offset(1.0, 1.0),
                      curve: Curves.easeOut,
                    ),
                _ActionCard(
                      icon: Icons.business,
                      title: 'Clients',
                      onTap: () => Get.toNamed(Routes.CLIENTS),
                    )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 1000.ms)
                    .scale(
                      begin: const Offset(0.85, 0.85),
                      end: const Offset(1.0, 1.0),
                      curve: Curves.easeOut,
                    ),
                _ActionCard(
                      icon: Icons.lightbulb,
                      title: 'Solutions',
                      onTap: () => Get.toNamed(Routes.SOLUTIONS),
                    )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 1050.ms)
                    .scale(
                      begin: const Offset(0.85, 0.85),
                      end: const Offset(1.0, 1.0),
                      curve: Curves.easeOut,
                    ),
                _ActionCard(
                      icon: Icons.apartment,
                      title: 'Industries',
                      onTap: () => Get.toNamed(Routes.INDUSTRIES),
                    )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 1100.ms)
                    .scale(
                      begin: const Offset(0.85, 0.85),
                      end: const Offset(1.0, 1.0),
                      curve: Curves.easeOut,
                    ),
                _ActionCard(
                      icon: Icons.work,
                      title: 'Career',
                      onTap: () => Get.toNamed(Routes.CAREER),
                    )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 1150.ms)
                    .scale(
                      begin: const Offset(0.85, 0.85),
                      end: const Offset(1.0, 1.0),
                      curve: Curves.easeOut,
                    ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ServicesTab extends GetView<HomeController> {
  const _ServicesTab();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFFFFF), Color(0xFFF0FDF4), Color(0xFFE8F5F1)],
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Our Services',
            style: Theme.of(context).textTheme.displayMedium,
          ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2, end: 0),

          const SizedBox(height: 8),

          Text(
                'Comprehensive IT solutions for your business',
                style: Theme.of(context).textTheme.bodyMedium,
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 200.ms)
              .slideX(begin: -0.2, end: 0),

          const SizedBox(height: 24),

          ...List.generate(
            controller.services.length,
            (index) =>
                _ServiceCard(
                      title: controller.services[index],
                      icon: _getServiceIcon(index),
                    )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: (300 + index * 100).ms)
                    .slideX(begin: 0.2, end: 0),
          ),
        ],
      ),
    );
  }

  IconData _getServiceIcon(int index) {
    const icons = [
      Icons.web,
      Icons.phone_android,
      Icons.cloud,
      Icons.psychology,
      Icons.security,
      Icons.business,
    ];
    return icons[index % icons.length];
  }
}

class _ProjectsTab extends GetView<HomeController> {
  const _ProjectsTab();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFFFFF), Color(0xFFF0FDF4), Color(0xFFE8F5F1)],
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Our Projects',
            style: Theme.of(context).textTheme.displayMedium,
          ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2, end: 0),

          const SizedBox(height: 8),

          Text(
                'Showcasing our latest work',
                style: Theme.of(context).textTheme.bodyMedium,
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 200.ms)
              .slideX(begin: -0.2, end: 0),

          const SizedBox(height: 24),

          ...List.generate(
            controller.projects.length,
            (index) => _ProjectCard(title: controller.projects[index])
                .animate()
                .fadeIn(duration: 600.ms, delay: (300 + index * 100).ms)
                .slideY(begin: 0.2, end: 0),
          ),
        ],
      ),
    );
  }
}

class _ProfileTab extends StatelessWidget {
  const _ProfileTab();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFFFFF), Color(0xFFF0FDF4), Color(0xFFE8F5F1)],
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Profile header
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.borderLight),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryGreen.withOpacity(0.08),
                  blurRadius: 12,
                  spreadRadius: 0,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00D084), Color(0xFF00B872)],
                    ),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 50,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'John Doe',
                  style: TextStyle(
                    color: AppTheme.textDark,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'john.doe@bhoomitechzone.com',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ).animate().fadeIn(duration: 600.ms).scale(),

          const SizedBox(height: 24),

          // Menu items
          _ProfileMenuItem(
                icon: Icons.info_outline,
                title: 'About Us',
                onTap: () => Get.toNamed(Routes.ABOUT),
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 300.ms)
              .slideX(begin: -0.2, end: 0),

          _ProfileMenuItem(
                icon: Icons.construction,
                title: 'Solutions',
                onTap: () => Get.toNamed(Routes.SOLUTIONS),
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 400.ms)
              .slideX(begin: -0.2, end: 0),

          _ProfileMenuItem(
                icon: Icons.business_center,
                title: 'Services',
                onTap: () => Get.toNamed(Routes.SERVICES),
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 500.ms)
              .slideX(begin: -0.2, end: 0),

          _ProfileMenuItem(
                icon: Icons.factory,
                title: 'Industries',
                onTap: () => Get.toNamed(Routes.INDUSTRIES),
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 600.ms)
              .slideX(begin: -0.2, end: 0),

          _ProfileMenuItem(
                icon: Icons.people,
                title: 'Our Clients',
                onTap: () => Get.toNamed(Routes.CLIENTS),
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 700.ms)
              .slideX(begin: -0.2, end: 0),

          _ProfileMenuItem(
                icon: Icons.work,
                title: 'Career',
                onTap: () => Get.toNamed(Routes.CAREER),
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 800.ms)
              .slideX(begin: -0.2, end: 0),

          _ProfileMenuItem(
                icon: Icons.contact_mail,
                title: 'Contact Us',
                onTap: () => Get.toNamed(Routes.CONTACT),
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 900.ms)
              .slideX(begin: -0.2, end: 0),

          _ProfileMenuItem(
                icon: Icons.settings,
                title: 'Settings',
                onTap: () {},
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 1000.ms)
              .slideX(begin: -0.2, end: 0),

          _ProfileMenuItem(
                icon: Icons.edit,
                title: 'Edit Profile',
                onTap: () {},
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 300.ms)
              .slideX(begin: -0.2, end: 0),

          _ProfileMenuItem(
                icon: Icons.settings,
                title: 'Settings',
                onTap: () {},
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 400.ms)
              .slideX(begin: -0.2, end: 0),

          _ProfileMenuItem(
                icon: Icons.help,
                title: 'Help & Support',
                onTap: () {},
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 500.ms)
              .slideX(begin: -0.2, end: 0),

          _ProfileMenuItem(icon: Icons.info, title: 'About', onTap: () {})
              .animate()
              .fadeIn(duration: 600.ms, delay: 600.ms)
              .slideX(begin: -0.2, end: 0),

          _ProfileMenuItem(
                icon: Icons.logout,
                title: 'Logout',
                onTap: () {
                  Get.back();
                },
                isDestructive: true,
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 700.ms)
              .slideX(begin: -0.2, end: 0),
        ],
      ),
    );
  }
}

class _CompactStatCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _CompactStatCard({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppTheme.primaryGreen, size: 28),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            color: AppTheme.textDark,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(
            color: AppTheme.textGrey,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            spreadRadius: 0,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.lightBg,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppTheme.primaryGreen, size: 32),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.textDark,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              color: AppTheme.textGrey,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [const Color(0xFFF0FDF4), Colors.white],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppTheme.primaryGreen.withOpacity(0.15),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryGreen.withOpacity(0.1),
              blurRadius: 12,
              spreadRadius: 0,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppTheme.primaryGreen.withOpacity(0.2),
                    AppTheme.primaryGreen.withOpacity(0.1),
                  ],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryGreen.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(icon, color: AppTheme.primaryGreen, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.textDark,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const _ServiceCard({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.toNamed('/service-detail/${Uri.encodeComponent(title)}');
      },
      borderRadius: BorderRadius.circular(18),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              spreadRadius: 0,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppTheme.lightBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppTheme.primaryGreen, size: 30),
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
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Tap to learn more',
                    style: TextStyle(
                      color: AppTheme.primaryGreen,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: AppTheme.textGrey,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final String title;

  const _ProjectCard({required this.title});

  // IT Project images based on title
  String _getProjectImage(String title) {
    if (title.contains('E-commerce') || title.contains('ecommerce')) {
      return 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=600';
    } else if (title.contains('Mobile') || title.contains('App')) {
      return 'https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=600';
    } else if (title.contains('Dashboard') || title.contains('Analytics')) {
      return 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=600';
    } else if (title.contains('CRM') || title.contains('Management')) {
      return 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=600';
    } else {
      return 'https://images.unsplash.com/photo-1487058792275-0ad4aaf24ca7?w=600';
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Navigate to project detail screen
        Get.toNamed('/service-detail/${Uri.encodeComponent(title)}');
      },
      borderRadius: BorderRadius.circular(18),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AppTheme.primaryGreen.withOpacity(0.2),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryGreen.withOpacity(0.2),
              blurRadius: 15,
              spreadRadius: 0,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Network image for project
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: CachedNetworkImage(
                imageUrl: _getProjectImage(title),
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppTheme.primaryGreen.withOpacity(0.15),
                        AppTheme.lightGreen.withOpacity(0.08),
                      ],
                    ),
                  ),
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppTheme.primaryGreen.withOpacity(0.15),
                        AppTheme.lightGreen.withOpacity(0.08),
                      ],
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.web,
                      size: 50,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                ),
              ),
            ),
            // Project title
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      AppTheme.textDark.withOpacity(0.9),
                    ],
                  ),
                ),
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;

  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDestructive
              ? Colors.red.withOpacity(0.3)
              : const Color(0xFFE5E7EB),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDestructive
                ? Colors.red.withOpacity(0.1)
                : AppTheme.lightBg,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: isDestructive ? Colors.red : AppTheme.primaryGreen,
            size: 22,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isDestructive ? Colors.red : AppTheme.textDark,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: isDestructive
              ? Colors.red.withOpacity(0.5)
              : AppTheme.textGrey,
        ),
        onTap: onTap,
      ),
    );
  }
}
