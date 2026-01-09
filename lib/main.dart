import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'bindings/app_binding.dart';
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
  // Preload asset manifest for instant image rendering
  await AssetManifestCache.preload();
  runApp(const DailyFixApp());
}

class DailyFixApp extends StatelessWidget {
  const DailyFixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'DailyFix Pro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialBinding: AppBinding(),
      initialRoute: '/login',
      getPages: [
        GetPage(name: '/login', page: () => const LoginPage()),
        GetPage(name: '/signup', page: () => const SignupPage()),
        GetPage(name: '/home', page: () => const HomePage()),
        GetPage(name: '/provider', page: () => const ProviderDetailPage()),
        GetPage(name: '/services', page: () => const ServiceListScreen()),
        GetPage(name: '/service-specification', page: () => const ServiceSpecificationPage()),
        GetPage(name: '/category-detail', page: () => const CategoryDetailPage()),
        GetPage(name: '/post-job', page: () => const PostJobPage()),
        GetPage(name: '/booking', page: () => const BookingPage()),
        GetPage(name: '/profile', page: () => const UserProfilePage()),
        GetPage(name: '/my-jobs', page: () => const MyJobsPage()),
        GetPage(name: '/job-detail', page: () => const JobDetailPage()),
      ],
    );
  }
}
