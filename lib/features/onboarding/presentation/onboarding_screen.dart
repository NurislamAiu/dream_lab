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

  // язык: 0 = казахский, 1 = русский, 2 = английский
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
    // TODO: подключить реальную локализацию при необходимости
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
      backgroundColor:
      isDark ? const Color(0xFF0E141B) : const Color(0xFFE9F3F9),
      body: SafeArea(
        child: Column(
          children: [
            // верхняя панель с переключателем флага
            HeaderBar(
              title: 'Dream Lab',
              flagEmoji: _flagEmoji,
              onFlagTap: _toggleLang,
            ),

            // слайды
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) =>
                    OnboardingCard(data: _pages[i].toPublic()),
              ),
            ),

            // индикатор страниц
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0, top: 8),
              child: PageDots(count: _pages.length, index: _index),
            ),

            // кнопки
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        side: BorderSide(
                          color: theme.colorScheme.primary.withOpacity(.35),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        foregroundColor: theme.colorScheme.primary,
                      ),
                      onPressed: _skip,
                      child: const Text("Позже"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: _next,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        transitionBuilder: (child, anim) => FadeTransition(
                          opacity: anim,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0.08, 0),
                              end: Offset.zero,
                            ).animate(anim),
                            child: child,
                          ),
                        ),
                        child: _index == _pages.length - 1
                            ? const Text("Начать", key: ValueKey('start'))
                            : const Text("Дальше", key: ValueKey('next')),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ----- простая внутренняя модель страниц -----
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