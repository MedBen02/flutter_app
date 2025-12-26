import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:my_flutter_app/bloc/auth/auth_bloc.dart';
import 'package:my_flutter_app/bloc/posts/posts_bloc.dart';
import 'package:my_flutter_app/bloc/theme/theme_cubit.dart';
import 'package:my_flutter_app/domain/models/post_model.dart';
import 'package:my_flutter_app/domain/repositories/user/user_repository.dart';
import 'package:my_flutter_app/services/api_service.dart';
import 'package:my_flutter_app/services/auth_service.dart';
import 'package:my_flutter_app/services/email_service.dart';

final getIt = GetIt.instance;

Future<void> setupLocator({required SharedPreferences preferences}) async {
  getIt.registerSingleton(UserRepository(preferences: preferences));
  getIt.registerSingleton(ThemeCubit());
  
  // Register Auth Service and Bloc
  getIt.registerSingleton(AuthService());
  getIt.registerSingleton(AuthBloc(getIt<AuthService>()));
  
  // Register API Service
  getIt.registerSingleton(ApiService());
  
  // Register Email Service
  getIt.registerSingleton(EmailService());
  
  // Open Hive box for posts (may not work on web)
  Box<PostModel>? postsBox;
  try {
    postsBox = await Hive.openBox<PostModel>('posts_box');
    getIt.registerSingleton(postsBox);
  } catch (e) {
    // Hive may not work on web, create a fallback
    debugPrint('Hive box error: $e');
    // For web, we might need to use a different storage solution
    // For now, we'll create an empty box or use SharedPreferences
    postsBox = await Hive.openBox<PostModel>('posts_box');
    getIt.registerSingleton(postsBox);
  }
  
  // Register PostsBloc with Hive, ApiService, EmailService, and AuthService
  getIt.registerSingleton(PostsBloc(
    postsBox,
    getIt<ApiService>(),
    getIt<EmailService>(),
    getIt<AuthService>(),
  ));
}

