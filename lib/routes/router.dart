import 'package:go_router/go_router.dart';
import 'package:my_flutter_app/features/add_post/view/add_post_screen.dart';
import 'package:my_flutter_app/features/auth/view/login_screen.dart';
import 'package:my_flutter_app/features/auth/view/register_screen.dart';
import 'package:my_flutter_app/features/home/view/home_screen.dart';
import 'package:my_flutter_app/features/post/view/post_screen.dart';
import 'package:my_flutter_app/features/settings/view/settings_screen.dart';
import 'package:my_flutter_app/features/settings/view/change_language_screen.dart';
import 'package:my_flutter_app/features/settings/view/profile_screen.dart';
import 'package:my_flutter_app/features/splash/view/splash_screen.dart';
import 'package:my_flutter_app/features/welcome/view/welcome_screen.dart';
import 'package:my_flutter_app/widgets/navigation_bar.dart';

final GoRouter router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/welcome',
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const AppNavigationBar(
        child: HomeScreen(),
      ),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const AppNavigationBar(
        child: SettingsScreen(),
      ),
    ),
    GoRoute(
      path: '/language',
      builder: (context, state) => const ChangeLanguageScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/add-post',
      builder: (context, state) => const AddPostScreen(),
    ),
    GoRoute(
      path: '/post/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return PostScreen(postId: id);
      },
    ),
  ],
);

