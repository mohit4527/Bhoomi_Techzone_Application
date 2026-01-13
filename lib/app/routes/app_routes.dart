part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const SPLASH = _Paths.SPLASH;
  static const LOGIN = _Paths.LOGIN;
  static const SIGNUP = _Paths.SIGNUP;
  static const HOME = _Paths.HOME;
  static const ABOUT = _Paths.ABOUT;
  static const SOLUTIONS = _Paths.SOLUTIONS;
  static const SERVICES = _Paths.SERVICES;
  static const SERVICE_DETAIL = _Paths.SERVICE_DETAIL;
  static const INDUSTRIES = _Paths.INDUSTRIES;
  static const CLIENTS = _Paths.CLIENTS;
  static const CAREER = _Paths.CAREER;
  static const CONTACT = _Paths.CONTACT;
}

abstract class _Paths {
  _Paths._();
  static const SPLASH = '/splash';
  static const LOGIN = '/login';
  static const SIGNUP = '/signup';
  static const HOME = '/home';
  static const ABOUT = '/about';
  static const SOLUTIONS = '/solutions';
  static const SERVICES = '/services';
  static const SERVICE_DETAIL = '/service-detail/:service';
  static const INDUSTRIES = '/industries';
  static const CLIENTS = '/clients';
  static const CAREER = '/career';
  static const CONTACT = '/contact';
}
