import 'package:flutter/material.dart';
import 'package:my_flutter_app/domain/repositories/user/user_repository.dart';
import 'package:my_flutter_app/locator/di.dart';
import 'package:my_flutter_app/routes/router.dart';
import 'package:my_flutter_app/i18n/strings.g.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = TranslationProvider.of(context).translations;
    
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              t.welcome,
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 10),
            Text(
              t.keep_track,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                getIt.get<UserRepository>().setWelcomeViewed(true);
                router.go('/login');
              },
              child: Text(t.go),
            ),
          ],
        ),
      ),
    );
  }
}

