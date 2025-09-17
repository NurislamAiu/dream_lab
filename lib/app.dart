import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'features/splash/presentation/splash_screen.dart';
import 'features/onboarding/presentation/onboarding_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1492E6),
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1492E6),
        brightness: Brightness.dark,
      ),
      routerConfig: _router,
    );
  }
}

// --- GoRouter config ---
final GlobalKey<NavigatorState> _rootNavKey = GlobalKey<NavigatorState>();

final GoRouter _router = GoRouter(
  navigatorKey: _rootNavKey,
  initialLocation: '/',
  // TODO: когда добавим сессии — включим redirect здесь.
  // redirect: (ctx, state) {
  //   final hasSession = false; // <- подставим реальную проверку
  //   if (state.fullPath == '/' && !hasSession) return '/onboarding';
  //   if (state.fullPath == '/' && hasSession)  return '/home';
  //   return null;
  // },
  routes: [
    GoRoute(
      path: '/',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      name: 'onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const _HomeScreenStub(),
    ),
  ],
);

// Временная заглушка Home (замени на свой экран)
class _HomeScreenStub extends StatelessWidget {
  const _HomeScreenStub();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('STEM Lab Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Home screen placeholder'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.go('/onboarding'),
              child: const Text('Go to Onboarding'),
            ),
          ],
        ),
      ),
    );
  }
}