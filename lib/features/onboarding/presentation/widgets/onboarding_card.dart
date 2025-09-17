import 'package:flutter/material.dart';

class OnboardingCardData {
  final String title;
  final String description;
  final String imagePath;
  const OnboardingCardData({
    required this.title,
    required this.description,
    required this.imagePath,
  });
}

class OnboardingCard extends StatelessWidget {
  const OnboardingCard({super.key, required this.data});
  final OnboardingCardData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Center(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(20),
        constraints: const BoxConstraints(maxWidth: 680),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // фото
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.asset(
                  data.imagePath,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 28),

            Text(
              data.title,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: .2,
              ),
            ),
            const SizedBox(height: 12),

            Text(
              data.description,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(.72),
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}