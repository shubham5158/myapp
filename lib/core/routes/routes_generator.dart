import 'package:flutter/material.dart';
import 'package:myapp/core/routes/route_name.dart';
import 'package:myapp/feature/Auth/presentation/pages/forgot_password.dart';
import 'package:myapp/feature/Auth/presentation/pages/login_page.dart';
import 'package:myapp/feature/Auth/presentation/pages/otp_verify.dart';
import 'package:myapp/feature/Auth/presentation/pages/register_page.dart';
import 'package:myapp/entry_screen.dart';
import 'package:myapp/feature/Home/presentation/pages/home.dart';
import 'package:myapp/feature/Home/presentation/pages/profile_screen.dart';
// Add this import

class RoutesGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteName.splash:
        return MaterialPageRoute(builder: (_) => const EntryScreen());

      case RouteName.homepage:
        return MaterialPageRoute(builder: (_) => const Home());

      case RouteName.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case RouteName.register:
        return MaterialPageRoute(builder: (_) => const RegisterPage());

      case RouteName.login:
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case RouteName.forgot_password:
        return MaterialPageRoute(builder: (_) => const ForgotPassword());

      case RouteName.otp_verify:
        return MaterialPageRoute(builder: (_) => const OtpVerify());

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder:
          (_) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: const Center(child: Text('Page not found')),
          ),
    );
  }
}
