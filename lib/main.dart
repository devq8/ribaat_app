import 'package:flutter/material.dart';

import 'theme/ribaat_theme.dart';

void main() {
  runApp(const RibaatApp());
}

class RibaatApp extends StatelessWidget {
  const RibaatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'رباط الحنابلة',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      theme: RibaatTheme.light,
      darkTheme: RibaatTheme.dark,
      themeMode: ThemeMode.system,
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const RibaatHomePage(),
    );
  }
}

class RibaatHomePage extends StatelessWidget {
  const RibaatHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('رباط الحنابلة'),
        actions: [
          IconButton(
            onPressed: () {},
            tooltip: 'الحساب',
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(tokens.space6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'بوابة الطالب',
                style: theme.textTheme.headlineMedium,
              ),
              SizedBox(height: tokens.space2),
              Text(
                'أساس التصميم لتطبيق رباط الحنابلة',
                style: theme.textTheme.bodyMedium,
              ),
              SizedBox(height: tokens.space6),
              Card(
                child: Padding(
                  padding: EdgeInsets.all(tokens.space5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Badge(
                        label: const Text('قيد الإعداد'),
                        backgroundColor: tokens.successBackground,
                        textColor: tokens.successForeground,
                      ),
                      SizedBox(height: tokens.space4),
                      Text(
                        'الدورات العلمية',
                        style: theme.textTheme.titleLarge,
                      ),
                      SizedBox(height: tokens.space2),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: 0.62,
                          minHeight: 8,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      SizedBox(height: tokens.space5),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton(
                              onPressed: () {},
                              child: const Text('متابعة'),
                            ),
                          ),
                          SizedBox(width: tokens.space3),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {},
                              child: const Text('استعراض'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
