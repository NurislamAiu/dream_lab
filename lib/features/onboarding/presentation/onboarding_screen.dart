import 'package:dreamlab/features/onboarding/presentation/widgets/onboarding_actions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'widgets/header_bar.dart';
import 'widgets/onboarding_card.dart';
import 'widgets/page_dots.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  int _currentLang = 0;

  final _pages = const [
    _ObPageData(
      title: "Добро пожаловать в Dream Lab",
      description:
          "Современное пространство в Астане: робототехника, настольные игры, 3D-печать и уютная атмосфера.",
      imagePath: "assets/onboarding/onboarding1.png",
    ),
    _ObPageData(
      title: "Тренируйся и создавай",
      description:
          "Поля FLL и FTC, мастер-классы, принтеры для прототипов и творчества — всё в одном месте.",
      imagePath: "assets/onboarding/onboarding2.png",
    ),
    _ObPageData(
      title: "Записывайся онлайн",
      description:
          "Выбирай поле, время и длительность. Быстрое бронирование прямо в приложении.",
      imagePath: "assets/onboarding/onboarding3.png",
    ),
  ];

  void _toggleLang() {
    setState(() => _currentLang = (_currentLang + 1) % 3);
  }

  String get _flagEmoji {
    switch (_currentLang) {
      case 0:
        return "🇰🇿";
      case 1:
        return "🇷🇺";
      case 2:
        return "🇺🇸";
      default:
        return "🇰🇿";
    }
  }

  void _next() {
    if (_index < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    } else {
      context.go('/home');
    }
  }

  void _skip() => context.go('/home');

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF0E141B)
          : const Color(0xFFE9F3F9),
      body: SafeArea(
        child: Column(
          children: [
            HeaderBar(
              title: 'Dream Lab',
              flagEmoji: _flagEmoji,
              onFlagTap: _toggleLang,
            ),

            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) =>
                    OnboardingCard(data: _pages[i].toPublic()),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(bottom: 16.0, top: 8),
              child: PageDots(count: _pages.length, index: _index),
            ),

            OnboardingActions(
              onSkip: _skip,
              onNext: _next,
              isLast: _index == _pages.length - 1,
            ),
          ],
        ),
      ),
    );
  }
}

class _ObPageData {
  final String title;
  final String description;
  final String imagePath;

  const _ObPageData({
    required this.title,
    required this.description,
    required this.imagePath,
  });

  OnboardingCardData toPublic() => OnboardingCardData(
    title: title,
    description: description,
    imagePath: imagePath,
  );
}
