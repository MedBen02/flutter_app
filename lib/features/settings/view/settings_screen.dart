import 'package:flutter/material.dart';
import 'package:my_flutter_app/bloc/auth/auth_bloc.dart';
import 'package:my_flutter_app/i18n/strings.g.dart';
import 'package:my_flutter_app/locator/di.dart';
import 'package:my_flutter_app/routes/router.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = TranslationProvider.of(context).translations;
    final authBloc = getIt<AuthBloc>();
    
    return Scaffold(
      appBar: AppBar(
        title: Text(t.settings),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.person),
            title: Text(t.profile),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => router.push('/profile'),
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(t.language),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => router.push('/language'),
          ),
          const Divider(),
          ListTile(
            leading: Icon(
              Icons.logout,
              color: Theme.of(context).colorScheme.error,
            ),
            title: Text(
              t.logout,
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(t.logout),
                  content: Text(t.logout_confirmation),
                  actions: [
                    TextButton(
                      onPressed: () => router.pop(),
                      child: Text(t.cancel),
                    ),
                    TextButton(
                      onPressed: () {
                        authBloc.add(LogoutRequested());
                        router.pop();
                        router.go('/login');
                      },
                      child: Text(
                        t.logout,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

