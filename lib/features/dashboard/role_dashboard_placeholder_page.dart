import 'package:flutter/material.dart';

import '../../core/auth/auth_controller.dart';
import '../../theme/ribaat_theme.dart';

class RoleDashboardPlaceholderPage extends StatelessWidget {
  const RoleDashboardPlaceholderPage({
    super.key,
    required this.role,
  });

  final UserRole role;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);
    final title = switch (role) {
      UserRole.student => 'لوحة الطالب',
      UserRole.teacher => 'لوحة المعلم',
      UserRole.admin => 'لوحة الإدارة',
    };

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(tokens.space6),
          child: Card(
            child: Padding(
              padding: EdgeInsets.all(tokens.space6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.dashboard_customize_outlined,
                      size: 48, color: tokens.green700),
                  SizedBox(height: tokens.space4),
                  Text(title, style: theme.textTheme.headlineSmall),
                  SizedBox(height: tokens.space2),
                  Text(
                    'صفحة مؤقتة لمسار ${role.arabicLabel} إلى أن تكتمل لوحة التحكم الخاصة به.',
                    style: theme.textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
