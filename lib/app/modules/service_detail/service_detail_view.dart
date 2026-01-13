import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme.dart';

class ServiceDetailView extends StatelessWidget {
  const ServiceDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String serviceName = Get.parameters['service'] ?? 'Service';
    final serviceData = _getServiceData(serviceName);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            backgroundColor: AppTheme.primaryGreen,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                serviceName,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: serviceData['image']!,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: AppTheme.primaryGreen,
                      child: const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: AppTheme.primaryGreen,
                      child: const Icon(
                        Icons.computer,
                        size: 80,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppTheme.primaryGreen.withOpacity(0.7),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFFFFFFF),
                    Color(0xFFF0FDF4),
                    Color(0xFFE8F5F1),
                  ],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Description
                    Text(
                          'Overview',
                          style: Theme.of(context).textTheme.headlineMedium,
                        )
                        .animate()
                        .fadeIn(duration: 600.ms)
                        .slideX(begin: -0.2, end: 0),
                    const SizedBox(height: 16),
                    Text(
                          serviceData['description']!,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.6,
                            color: AppTheme.textDark,
                          ),
                        )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 200.ms)
                        .slideY(begin: 0.2, end: 0),

                    const SizedBox(height: 30),

                    // Key Features
                    Text(
                          'Key Features',
                          style: Theme.of(context).textTheme.headlineMedium,
                        )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 400.ms)
                        .slideX(begin: -0.2, end: 0),
                    const SizedBox(height: 16),

                    ...List.generate(
                      serviceData['features']!.split('\n').length,
                      (index) {
                        final feature = serviceData['features']!.split(
                          '\n',
                        )[index];
                        return Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: AppTheme.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppTheme.borderLight),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppTheme.primaryGreen.withOpacity(
                                      0.05,
                                    ),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: AppTheme.primaryGreen.withOpacity(
                                        0.1,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Icon(
                                      Icons.check_circle,
                                      color: AppTheme.primaryGreen,
                                      size: 24,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      feature,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        color: AppTheme.textDark,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                            .animate()
                            .fadeIn(
                              duration: 600.ms,
                              delay: (600 + index * 100).ms,
                            )
                            .slideX(begin: 0.2, end: 0);
                      },
                    ),

                    const SizedBox(height: 30),

                    // CTA Button
                    SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Get.snackbar(
                                'Contact Us',
                                'Our team will reach out to you shortly!',
                                backgroundColor: AppTheme.primaryGreen,
                                colorText: Colors.white,
                                icon: const Icon(
                                  Icons.check_circle,
                                  color: Colors.white,
                                ),
                              );
                            },
                            icon: const Icon(Icons.contact_phone),
                            label: const Text('Get Started'),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 1000.ms)
                        .scale(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Map<String, String> _getServiceData(String serviceName) {
    final services = {
      'Web Development': {
        'image':
            'https://images.unsplash.com/photo-1547658719-da2b51169166?w=800',
        'description':
            'Build stunning, responsive websites and web applications tailored to your business needs. We use the latest technologies like React, Angular, Vue.js, and modern backend frameworks to deliver fast, scalable, and secure web solutions.',
        'features':
            'Responsive Design\nModern UI/UX\nFast Loading Speed\nSEO Optimized\nCross-browser Compatible\nSecure & Scalable',
      },
      'Mobile App Development': {
        'image':
            'https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=800',
        'description':
            'Create powerful native and cross-platform mobile applications for iOS and Android. Using Flutter, React Native, and native technologies, we deliver smooth, feature-rich apps that engage your users.',
        'features':
            'Native & Cross-platform\nBeautiful UI/UX\nOffline Capability\nPush Notifications\nIn-app Purchases\nCloud Integration',
      },
      'UI/UX Design': {
        'image':
            'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=800',
        'description':
            'Design exceptional user experiences with our expert UI/UX services. We create intuitive, accessible, and visually stunning interfaces that delight users and drive conversions.',
        'features':
            'User Research\nWireframing & Prototyping\nVisual Design\nInteraction Design\nUsability Testing\nBrand Identity',
      },
      'Cloud Solutions': {
        'image':
            'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=800',
        'description':
            'Leverage the power of cloud computing with AWS, Azure, and Google Cloud. We help you migrate, deploy, and manage your applications in the cloud with maximum efficiency and security.',
        'features':
            'Cloud Migration\nServerless Architecture\nAuto Scaling\nCost Optimization\n24/7 Monitoring\nBackup & Recovery',
      },
      'Digital Marketing': {
        'image':
            'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=800',
        'description':
            'Boost your online presence with our comprehensive digital marketing services. From SEO and content marketing to social media and PPC campaigns, we help you reach your target audience effectively.',
        'features':
            'SEO & SEM\nSocial Media Marketing\nContent Marketing\nEmail Campaigns\nAnalytics & Reporting\nBrand Strategy',
      },
      'E-commerce Solutions': {
        'image':
            'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800',
        'description':
            'Build a powerful online store with our e-commerce solutions. We create feature-rich platforms using Shopify, WooCommerce, Magento, and custom solutions that drive sales and enhance customer experience.',
        'features':
            'Shopping Cart\nPayment Gateway Integration\nInventory Management\nOrder Tracking\nMulti-vendor Support\nMobile Commerce',
      },
      'AI & Machine Learning': {
        'image':
            'https://images.unsplash.com/photo-1677442136019-21780ecad995?w=800',
        'description':
            'Harness the power of AI and ML to automate processes, gain insights, and make data-driven decisions. We develop intelligent solutions using TensorFlow, PyTorch, and cutting-edge AI technologies.',
        'features':
            'Predictive Analytics\nNatural Language Processing\nComputer Vision\nChatbots & Virtual Assistants\nRecommendation Systems\nData Mining',
      },
      'Cybersecurity': {
        'image':
            'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?w=800',
        'description':
            'Protect your digital assets with our comprehensive cybersecurity services. We provide security audits, penetration testing, and implement robust security measures to safeguard your business.',
        'features':
            'Security Audits\nPenetration Testing\nData Encryption\nAccess Control\nThreat Detection\nCompliance Management',
      },
    };

    return services[serviceName] ??
        {
          'image':
              'https://images.unsplash.com/photo-1487058792275-0ad4aaf24ca7?w=800',
          'description':
              'Professional IT services tailored to your business needs.',
          'features': 'Custom Solutions\nExpert Team\nQuality Assurance',
        };
  }
}
