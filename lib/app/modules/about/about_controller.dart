import 'package:get/get.dart';

class AboutController extends GetxController {
  final List<Map<String, dynamic>> achievements = [
    {'number': '4+', 'title': 'Years Experience', 'icon': '🎯'},
    {'number': '480+', 'title': 'Projects Completed', 'icon': '🚀'},
    {'number': '389+', 'title': 'Satisfied Clients', 'icon': '😊'},
    {'number': '50+', 'title': 'Team Members', 'icon': '👥'},
  ];

  final List<Map<String, String>> values = [
    {'title': 'Innovation', 'description': 'Cutting-edge technology solutions'},
    {'title': 'Quality', 'description': 'Excellence in every project'},
    {'title': 'Trust', 'description': 'Building long-term partnerships'},
    {'title': 'Growth', 'description': 'Empowering business success'},
  ];
}
