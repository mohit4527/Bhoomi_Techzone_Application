import 'package:get/get.dart';

class IndustriesController extends GetxController {
  final List<Map<String, dynamic>> industries = [
    {
      'title': 'Healthcare',
      'icon': '🏥',
      'description':
          'Digital solutions for healthcare providers and medical institutions',
      'services': [
        'Patient Management',
        'Telemedicine',
        'Medical Records',
        'Appointment Systems',
      ],
    },
    {
      'title': 'E-Commerce & Retail',
      'icon': '🛍️',
      'description':
          'Complete e-commerce platforms and retail management systems',
      'services': [
        'Online Stores',
        'Inventory Management',
        'Payment Integration',
        'Customer Analytics',
      ],
    },
    {
      'title': 'Education',
      'icon': '📚',
      'description': 'Learning management systems and educational platforms',
      'services': [
        'E-Learning Platforms',
        'Student Management',
        'Online Assessment',
        'Virtual Classrooms',
      ],
    },
    {
      'title': 'Finance & Banking',
      'icon': '💰',
      'description': 'Secure financial applications and banking solutions',
      'services': [
        'Mobile Banking',
        'Payment Gateways',
        'Loan Management',
        'Financial Analytics',
      ],
    },
    {
      'title': 'Real Estate',
      'icon': '🏢',
      'description': 'Property management and real estate platforms',
      'services': [
        'Property Listings',
        'CRM Systems',
        'Virtual Tours',
        'Lead Management',
      ],
    },
    {
      'title': 'Hospitality & Travel',
      'icon': '✈️',
      'description': 'Booking systems and hospitality management solutions',
      'services': [
        'Hotel Booking',
        'Travel Planning',
        'Reservation Systems',
        'Customer Reviews',
      ],
    },
    {
      'title': 'Manufacturing',
      'icon': '🏭',
      'description': 'Enterprise resource planning and manufacturing solutions',
      'services': [
        'Production Planning',
        'Supply Chain',
        'Quality Control',
        'Inventory Tracking',
      ],
    },
    {
      'title': 'Media & Entertainment',
      'icon': '🎬',
      'description': 'Content management and streaming platforms',
      'services': [
        'Video Streaming',
        'Content Management',
        'Social Media',
        'Digital Publishing',
      ],
    },
  ];
}
