import 'package:flutter/material.dart';

class PageDots extends StatelessWidget {
  const PageDots({super.key, required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
            (i) => AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: 8,
          width: i == index ? 24 : 8,
          margin: const EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            color: i == index
                ? theme.colorScheme.primary
                : theme.colorScheme.primary.withOpacity(.28),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}