import 'package:flutter/material.dart';

class HeaderBar extends StatelessWidget {
  const HeaderBar({
    super.key,
    required this.title,
    required this.flagEmoji,
    required this.onFlagTap,
  });

  final String title;
  final String flagEmoji;
  final VoidCallback onFlagTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: .5,
              color: isDark
                  ? Colors.white.withOpacity(.9)
                  : const Color(0xFF0E141B),
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: onFlagTap,
            icon: Text(
              flagEmoji,
              style: const TextStyle(fontSize: 28),
            ),
          ),
        ],
      ),
    );
  }
}