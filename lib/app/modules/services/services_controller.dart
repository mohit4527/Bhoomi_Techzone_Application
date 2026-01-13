import 'package:get/get.dart';

class ServicesController extends GetxController {
  final List<Map<String, dynamic>> allServices = [
    {
      'title': 'Web Development',
      'icon': '🌐',
      'description':
          'Custom, responsive websites built with latest technologies',
      'features': [
        'Responsive Design',
        'SEO Optimized',
        'Fast Performance',
        'Secure',
      ],
    },
    {
      'title': 'Mobile App Development',
      'icon': '📱',
      'description': 'Native and cross-platform mobile applications',
      'features': [
        'iOS & Android',
        'Cross-Platform',
        'User-Friendly',
        'Scalable',
      ],
    },
    {
      'title': 'Software Development',
      'icon': '💻',
      'description': 'Custom enterprise software solutions',
      'features': [
        'Custom Solutions',
        'Integration',
        'Cloud-Based',
        'Maintenance',
      ],
    },
    {
      'title': 'E-Commerce Solutions',
      'icon': '🛒',
      'description': 'Complete e-commerce platforms with payment integration',
      'features': [
        'Shopping Cart',
        'Payment Gateway',
        'Inventory',
        'Analytics',
      ],
    },
    {
      'title': 'Digital Marketing',
      'icon': '📈',
      'description': 'SEO, SEM, and social media marketing services',
      'features': ['SEO', 'Social Media', 'Content Marketing', 'Analytics'],
    },
    {
      'title': 'UI/UX Design',
      'icon': '🎨',
      'description': 'Beautiful and intuitive user interface designs',
      'features': ['User Research', 'Wireframing', 'Prototyping', 'Testing'],
    },
    {
      'title': 'Cloud Solutions',
      'icon': '☁️',
      'description': 'Scalable cloud infrastructure and migration',
      'features': ['AWS', 'Azure', 'Google Cloud', 'Migration'],
    },
    {
      'title': 'IT Consulting',
      'icon': '💼',
      'description': 'Expert technology consulting for your business',
      'features': ['Strategy', 'Planning', 'Implementation', 'Support'],
    },
  ];
}
