import 'package:flutter/material.dart';
import 'package:my_flutter_app/routes/router.dart';
import 'package:my_flutter_app/i18n/strings.g.dart';

class AppNavigationBar extends StatelessWidget {
  final Widget child;
  
  const AppNavigationBar({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final t = TranslationProvider.of(context).translations;
    final currentLocation = router.routerDelegate.currentConfiguration.uri.path;
    
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentLocation == '/home' ? 0 : 1,
        onTap: (index) {
          if (index == 0) {
            router.go('/home');
          } else {
            router.go('/settings');
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: t.home,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings),
            label: t.settings,
          ),
        ],
      ),
    );
  }
}

