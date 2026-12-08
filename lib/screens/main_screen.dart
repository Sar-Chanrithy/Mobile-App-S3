import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import 'meal_screen.dart';
import 'settings_screen.dart';
import 'student_adding_screen.dart';
import 'student_screen.dart';

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PersistentTabView(
      tabs: [
        PersistentTabConfig(
          screen: const StudentScreen(),
          navigatorConfig: NavigatorConfig(
            routes: {
              '/students/add': (context) => const StudentAddingScreen(),
            },
          ),
          item: ItemConfig(
            icon: const Icon(Icons.person),
            title: "Students",
            activeForegroundColor:
                Theme.of(context).colorScheme.onTertiaryContainer,
            inactiveForegroundColor:
                Theme.of(context).colorScheme.onTertiaryContainer,
          ),
        ),
        PersistentTabConfig(
          screen: const MealScreen(),
          item: ItemConfig(
            icon: const Icon(Icons.shopping_bag),
            title: "Products",
            activeForegroundColor:
                Theme.of(context).colorScheme.onTertiaryContainer,
            inactiveForegroundColor:
                Theme.of(context).colorScheme.onTertiaryContainer,
          ),
        ),
        PersistentTabConfig(
          screen: const SettingsScreen(),
          item: ItemConfig(
            icon: const Icon(Icons.settings),
            title: "Settings",
            activeForegroundColor:
                Theme.of(context).colorScheme.onTertiaryContainer,
            inactiveForegroundColor:
                Theme.of(context).colorScheme.onTertiaryContainer,
          ),
        ),
      ],
      navBarBuilder: (navBarConfig) => Style4BottomNavBar(
        navBarConfig: navBarConfig,
        navBarDecoration: NavBarDecoration(
          color: Theme.of(context).colorScheme.tertiaryContainer,
        ),
      ),
    );
  }
}
