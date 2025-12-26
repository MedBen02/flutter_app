import 'package:flutter/material.dart';
import 'package:my_flutter_app/domain/repositories/user/user_repository.dart';
import 'package:my_flutter_app/locator/di.dart';
import 'package:my_flutter_app/routes/router.dart';
import 'package:my_flutter_app/i18n/strings.g.dart';

class ChangeLanguageScreen extends StatelessWidget {
  const ChangeLanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = TranslationProvider.of(context).translations;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(t.language),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            title: Text(t.english),
            onTap: () {
              LocaleSettings.setLocale(AppLocale.en);
              getIt.get<UserRepository>().setLanguage('en');
              router.go('/home');
            },
          ),
          ListTile(
            title: Text(t.french),
            onTap: () {
              LocaleSettings.setLocale(AppLocale.fr);
              getIt.get<UserRepository>().setLanguage('fr');
              router.go('/home');
            },
          ),
        ],
      ),
    );
  }
}

