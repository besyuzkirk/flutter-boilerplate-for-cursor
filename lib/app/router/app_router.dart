import 'package:go_router/go_router.dart';
import '../../core/constants/app_constants.dart';
import '../../features/splash/splash_page.dart';
import '../../features/home/home_page.dart';

final appRouter = GoRouter(
  initialLocation: AppConstants.routeSplash,
  routes: [
    GoRoute(
      path: AppConstants.routeSplash,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: AppConstants.routeHome,
      builder: (context, state) => const HomePage(),
    ),
  ],
);

