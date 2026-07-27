import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/ribaat_theme.dart';

enum AuthPlaceholderMode { login, register }

class AuthPlaceholderPage extends StatelessWidget {
  const AuthPlaceholderPage({
    super.key,
    required this.mode,
    this.from,
  });

  final AuthPlaceholderMode mode;
  final String? from;

  bool get _isLogin => mode == AuthPlaceholderMode.login;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);
    final title = _isLogin ? 'تسجيل الدخول' : 'إنشاء حساب';
    final alternateTitle =
        _isLogin ? 'إنشاء حساب جديد' : 'لديك حساب؟ سجل الدخول';
    final alternatePath = _isLogin
        ? Uri(path: '/register', queryParameters: _fromQuery).toString()
        : Uri(path: '/login', queryParameters: _fromQuery).toString();

    return Scaffold(
      appBar: AppBar(
        title: const Text('رباط الحنابلة'),
        actions: [
          TextButton.icon(
            onPressed: () => context.go('/courses'),
            icon: const Icon(Icons.menu_book_outlined),
            label: const Text('الدورات'),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(tokens.space6),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Card(
                child: Padding(
                  padding: EdgeInsets.all(tokens.space6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(
                        _isLogin
                            ? Icons.lock_outline
                            : Icons.person_add_alt_1_outlined,
                        size: 44,
                        color: tokens.green700,
                      ),
                      SizedBox(height: tokens.space4),
                      Text(
                        title,
                        style: theme.textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: tokens.space2),
                      Text(
                        'هذه صفحة مؤقتة لحماية المسارات إلى أن تكتمل واجهة المصادقة وربط API.',
                        style: theme.textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      if (from != null && from!.isNotEmpty) ...[
                        SizedBox(height: tokens.space4),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: tokens.surfaceSunken,
                            borderRadius:
                                BorderRadius.circular(tokens.radiusMedium),
                            border: Border.all(color: tokens.borderSubtle),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(tokens.space3),
                            child: Text(
                              'سنعود بك إلى: $from',
                              style: theme.textTheme.bodySmall,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                      SizedBox(height: tokens.space6),
                      FilledButton(
                        onPressed: null,
                        child: Text(_isLogin ? 'الدخول' : 'تسجيل الحساب'),
                      ),
                      SizedBox(height: tokens.space3),
                      OutlinedButton(
                        onPressed: () => context.go(alternatePath),
                        child: Text(alternateTitle),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Map<String, String>? get _fromQuery {
    if (from == null || from!.isEmpty) {
      return null;
    }
    return {'from': from!};
  }
}
