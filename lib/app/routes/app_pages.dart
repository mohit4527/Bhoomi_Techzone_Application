import 'package:get/get.dart';
import '../modules/splash/splash_view.dart';
import '../modules/splash/splash_binding.dart';
import '../modules/login/login_view.dart';
import '../modules/login/login_binding.dart';
import '../modules/signup/signup_view.dart';
import '../modules/signup/signup_binding.dart';
import '../modules/home/home_view.dart';
import '../modules/home/home_binding.dart';
import '../modules/about/about_view.dart';
import '../modules/about/about_binding.dart';
import '../modules/solutions/solutions_view.dart';
import '../modules/solutions/solutions_binding.dart';
import '../modules/services/services_view.dart';
import '../modules/services/services_binding.dart';
import '../modules/service_detail/service_detail_view.dart';
import '../modules/industries/industries_view.dart';
import '../modules/industries/industries_binding.dart';
import '../modules/clients/clients_view.dart';
import '../modules/clients/clients_binding.dart';
import '../modules/career/career_view.dart';
import '../modules/career/career_binding.dart';
import '../modules/contact/contact_view.dart';
import '../modules/contact/contact_binding.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.SIGNUP,
      page: () => const SignupView(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.ABOUT,
      page: () => const AboutView(),
      binding: AboutBinding(),
    ),
    GetPage(
      name: _Paths.SOLUTIONS,
      page: () => const SolutionsView(),
      binding: SolutionsBinding(),
    ),
    GetPage(
      name: _Paths.SERVICES,
      page: () => const ServicesView(),
      binding: ServicesBinding(),
    ),
    GetPage(name: _Paths.SERVICE_DETAIL, page: () => const ServiceDetailView()),
    GetPage(
      name: _Paths.INDUSTRIES,
      page: () => const IndustriesView(),
      binding: IndustriesBinding(),
    ),
    GetPage(
      name: _Paths.CLIENTS,
      page: () => const ClientsView(),
      binding: ClientsBinding(),
    ),
    GetPage(
      name: _Paths.CAREER,
      page: () => const CareerView(),
      binding: CareerBinding(),
    ),
    GetPage(
      name: _Paths.CONTACT,
      page: () => const ContactView(),
      binding: ContactBinding(),
    ),
  ];
}
