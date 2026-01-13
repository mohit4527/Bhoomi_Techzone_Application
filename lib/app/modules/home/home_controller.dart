import 'package:get/get.dart';

class HomeController extends GetxController {
  final selectedIndex = 0.obs;

  final List<String> services = [
    'Web Development',
    'Mobile Apps',
    'Cloud Solutions',
    'AI & ML',
    'Cybersecurity',
    'IT Consulting',
  ];

  final List<String> projects = [
    'E-Commerce Platform',
    'Healthcare App',
    'Fintech Solution',
    'Education Portal',
  ];

  void changeTab(int index) {
    selectedIndex.value = index;
  }
}
