import 'package:get/get.dart';

class ClientsController extends GetxController {
  final List<Map<String, dynamic>> stats = [
    {
      'number': '250+',
      'title': 'Projects Completed',
      'icon': '🚀',
      'color': '0xFF2ECC71',
    },
    {
      'number': '300+',
      'title': 'Happy Clients',
      'icon': '😊',
      'color': '0xFF27AE60',
    },
    {
      'number': '50+',
      'title': 'Countries Served',
      'icon': '🌍',
      'color': '0xFF00D084',
    },
    {
      'number': '98%',
      'title': 'Client Satisfaction',
      'icon': '⭐',
      'color': '0xFF2ECC71',
    },
  ];

  final List<Map<String, dynamic>> categories = [
    {'title': 'Websites', 'count': '150+', 'icon': '🌐'},
    {'title': 'Mobile Applications', 'count': '80+', 'icon': '📱'},
    {'title': 'Custom Softwares', 'count': '45+', 'icon': '💻'},
    {'title': 'CRM Softwares', 'count': '30+', 'icon': '📊'},
    {'title': 'HRMS Softwares', 'count': '25+', 'icon': '👥'},
  ];

  final List<Map<String, String>> testimonials = [
    {
      'name': 'Rajesh Kumar',
      'company': 'Tech Solutions Ltd.',
      'review':
          'Outstanding service! Bhoomi Techzone delivered our project on time with excellent quality.',
      'rating': '5',
    },
    {
      'name': 'Priya Sharma',
      'company': 'Digital Marketing Pro',
      'review':
          'Professional team with great expertise. Highly recommend their services!',
      'rating': '5',
    },
    {
      'name': 'Amit Patel',
      'company': 'E-Commerce Hub',
      'review':
          'Best IT company in Noida! They transformed our business with their innovative solutions.',
      'rating': '5',
    },
  ];
}
