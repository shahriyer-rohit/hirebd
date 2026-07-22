import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'screens/auth/login_page.dart';
import 'screens/auth/signup_page.dart';
import 'screens/home/home.dart';
import 'screens/provider/provider_detail.dart';
import 'screens/category/service_list.dart';
import 'screens/category/category_detail.dart';
import 'screens/job/post_job_page.dart';
import 'screens/booking/booking_page.dart';
import 'screens/profile/user_profile_page.dart';
import 'screens/jobs/my_jobs_page.dart';
import 'screens/jobs/job_detail_page.dart';
import 'screens/category/service_specification_page.dart';
import 'widgets/asset_image.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AssetManifestCache.preload();
  runApp(const DailyFixApp());
}

class DailyFixApp extends StatelessWidget {
  const DailyFixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DailyFix Pro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/login',
      onGenerateRoute: buildRoute,
    );
  }

  Route<dynamic> buildRoute(RouteSettings settings) {
    final page = getPage(settings.name ?? '/login');

    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: const Duration(milliseconds: 260),
      reverseTransitionDuration: const Duration(milliseconds: 220),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final fade = CurvedAnimation(parent: animation, curve: Curves.easeInOut);
        final slide = Tween<Offset>(
          begin: const Offset(0.08, 0),
          end: Offset.zero,
        ).animate(animation);

        return FadeTransition(
          opacity: fade,
          child: SlideTransition(position: slide, child: child),
        );
      },
    );
  }

  Widget getPage(String name) {
    switch (name) {
      case '/login':
        return const LoginPage();
      case '/signup':
        return const SignupPage();
      case '/home':
        return const HomePage();
      case '/provider':
        return const ProviderDetailPage();
      case '/services':
        return const ServiceListScreen();
      case '/service-specification':
        return const ServiceSpecificationPage();
      case '/category-detail':
        return const CategoryDetailPage();
      case '/post-job':
        return const PostJobPage();
      case '/booking':
        return const BookingPage();
      case '/profile':
        return const UserProfilePage();
      case '/my-jobs':
        return const MyJobsPage();
      case '/job-detail':
        return const JobDetailPage();
      default:
        return const LoginPage();
    }
  }
}

