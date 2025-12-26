import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/bloc/auth/auth_bloc.dart';
import 'package:my_flutter_app/bloc/posts/posts_bloc.dart';
import 'package:my_flutter_app/domain/repositories/user/user_repository.dart';
import 'package:my_flutter_app/locator/di.dart';
import 'package:my_flutter_app/routes/router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final _authBloc = getIt<AuthBloc>();
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();
    // Add a timeout to prevent infinite loading
    Future.delayed(const Duration(seconds: 3), () {
      if (!_hasNavigated && mounted) {
        // If still loading after 3 seconds, check auth state directly
        final currentState = _authBloc.state;
        if (currentState is AuthInitial || currentState is AuthLoading) {
          // Force check auth
          _authBloc.add(AuthCheckRequested());
          // If still no response, go to login
          Future.delayed(const Duration(seconds: 2), () {
            if (!_hasNavigated && mounted) {
              router.go('/login');
            }
          });
        }
      }
    });
    
    // Request auth check
    _authBloc.add(AuthCheckRequested());
  }

  void _handleNavigation(String route) {
    if (!_hasNavigated && mounted) {
      _hasNavigated = true;
      router.go(route);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      bloc: _authBloc,
      listener: (context, state) {
        if (state is Authenticated) {
          // Set userId in PostsBloc
          getIt<PostsBloc>().setUserId(state.userId);
          final userRepository = getIt<UserRepository>();
          _handleNavigation(userRepository.isViewed ? '/home' : '/welcome');
        } else if (state is Unauthenticated) {
          _handleNavigation('/login');
        } else if (state is AuthError) {
          // On error, go to login
          _handleNavigation('/login');
        }
      },
      child: BlocBuilder<AuthBloc, AuthState>(
        bloc: _authBloc,
        builder: (context, state) {
          // If we're still in initial state after a moment, show loading
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 20),
                  if (state is AuthError)
                    Text(
                      'Error: ${state.message}',
                      style: const TextStyle(color: Colors.red),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

