import 'package:get/get.dart';

class SolutionsController extends GetxController {
  final List<Map<String, dynamic>> developmentSolutions = [
    {
      'title': 'Web Development',
      'icon': '🌐',
      'description':
          'Custom websites and web applications built with modern frameworks',
    },
    {
      'title': 'Mobile App Development',
      'icon': '📱',
      'description':
          'Native and cross-platform mobile apps for iOS and Android',
    },
    {
      'title': 'Software Development',
      'icon': '💻',
      'description':
          'Enterprise software solutions tailored to your business needs',
    },
    {
      'title': 'Website Design',
      'icon': '🎨',
      'description': 'Beautiful, responsive, and user-friendly website designs',
    },
  ];

  final List<Map<String, dynamic>> marketingSolutions = [
    {
      'title': 'SEO & Digital Marketing',
      'icon': '📈',
      'description':
          'Boost your online visibility and reach your target audience',
    },
    {
      'title': 'Social Media Marketing',
      'icon': '📣',
      'description': 'Engage your audience across all social media platforms',
    },
    {
      'title': 'Content Marketing',
      'icon': '✍️',
      'description': 'Create compelling content that drives engagement',
    },
    {
      'title': 'SEO Optimization',
      'icon': '🔍',
      'description': 'Improve your search engine rankings and organic traffic',
    },
  ];

  final List<Map<String, dynamic>> supportSolutions = [
    {
      'title': 'IT Consulting',
      'icon': '💼',
      'description': 'Expert guidance for your technology initiatives',
    },
    {
      'title': '24/7 Support',
      'icon': '🛟',
      'description': 'Round-the-clock technical support for your business',
    },
    {
      'title': 'App Maintenance',
      'icon': '🔧',
      'description': 'Keep your applications running smoothly',
    },
    {
      'title': 'Web Maintenance',
      'icon': '⚙️',
      'description': 'Regular updates and maintenance for your website',
    },
  ];
}
