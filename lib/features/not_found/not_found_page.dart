import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/ribaat_theme.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('رباط الحنابلة')),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(tokens.space6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.search_off, size: 48, color: tokens.ink500),
              SizedBox(height: tokens.space4),
              Text('الصفحة غير موجودة', style: theme.textTheme.titleLarge),
              SizedBox(height: tokens.space2),
              Text(
                'لم نتمكن من العثور على المسار المطلوب.',
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: tokens.space5),
              FilledButton.icon(
                onPressed: () => context.go('/courses'),
                icon: const Icon(Icons.menu_book_outlined),
                label: const Text('العودة إلى الدورات'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
