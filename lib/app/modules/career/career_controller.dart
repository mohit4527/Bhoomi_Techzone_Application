import 'package:get/get.dart';

class CareerController extends GetxController {
  final List<Map<String, dynamic>> openings = [
    {
      'title': 'Flutter Developer',
      'type': 'Full-Time',
      'experience': '2-4 Years',
      'location': 'Noida, India',
      'skills': ['Flutter', 'Dart', 'Firebase', 'REST APIs'],
    },
    {
      'title': 'React Native Developer',
      'type': 'Full-Time',
      'experience': '2-3 Years',
      'location': 'Noida, India',
      'skills': ['React Native', 'JavaScript', 'Redux', 'Mobile Development'],
    },
    {
      'title': 'Full Stack Developer',
      'type': 'Full-Time',
      'experience': '3-5 Years',
      'location': 'Noida, India',
      'skills': ['Node.js', 'React', 'MongoDB', 'AWS'],
    },
    {
      'title': 'UI/UX Designer',
      'type': 'Full-Time',
      'experience': '2-4 Years',
      'location': 'Noida, India',
      'skills': ['Figma', 'Adobe XD', 'Prototyping', 'User Research'],
    },
    {
      'title': 'Digital Marketing Executive',
      'type': 'Full-Time',
      'experience': '1-3 Years',
      'location': 'Noida, India',
      'skills': ['SEO', 'Google Ads', 'Social Media', 'Content Marketing'],
    },
  ];

  final List<String> benefits = [
    '🎯 Competitive Salary',
    '🏥 Health Insurance',
    '📚 Learning & Development',
    '🌴 Paid Time Off',
    '💻 Latest Technology Stack',
    '🚀 Career Growth Opportunities',
    '🎉 Team Building Activities',
    '☕ Flexible Work Hours',
  ];
}
