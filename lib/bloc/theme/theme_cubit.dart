import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/theme/theme_data.dart';

class ThemeCubit extends Cubit<ThemeData> {
  ThemeCubit() : super(AppTheme.lightTheme);

  void toggleTheme(bool isDark) {
    emit(isDark ? AppTheme.darkTheme : AppTheme.lightTheme);
  }
}

