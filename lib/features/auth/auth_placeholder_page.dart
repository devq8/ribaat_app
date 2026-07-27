import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/api/ribaat_api.dart';
import '../../core/auth/auth_controller.dart';
import '../../theme/ribaat_theme.dart';

enum AuthPlaceholderMode { login, register }

class AuthPlaceholderPage extends StatefulWidget {
  const AuthPlaceholderPage({
    super.key,
    required this.mode,
    this.from,
  });

  final AuthPlaceholderMode mode;
  final String? from;

  @override
  State<AuthPlaceholderPage> createState() => _AuthPlaceholderPageState();
}

class _AuthPlaceholderPageState extends State<AuthPlaceholderPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isSubmitting = false;
  String? _error;

  bool get _isLogin => widget.mode == AuthPlaceholderMode.login;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    setState(() {
      _isSubmitting = true;
      _error = null;
    });
    try {
      final api = context.read<RibaatApiDataSource>();
      final session = _isLogin
          ? await api.login(
              email: _emailController.text.trim(),
              password: _passwordController.text,
            )
          : await api.register(
              name: _nameController.text.trim(),
              email: _emailController.text.trim(),
              password: _passwordController.text,
            );
      if (!mounted) {
        return;
      }
      context.read<AuthController>().signInWithSession(session);
      context.go(widget.from?.isNotEmpty == true ? widget.from! : '/dashboard');
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _error = 'تعذرت المصادقة. تحقق من البيانات أو اتصال الخادم.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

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
                  child: Form(
                    key: _formKey,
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
                        if (widget.from != null && widget.from!.isNotEmpty) ...[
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
                                'سنعود بك إلى: ${widget.from}',
                                style: theme.textTheme.bodySmall,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                        SizedBox(height: tokens.space5),
                        if (!_isLogin) ...[
                          TextFormField(
                            controller: _nameController,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              labelText: 'الاسم',
                              prefixIcon: Icon(Icons.person_outline),
                            ),
                            validator: (value) =>
                                value == null || value.trim().isEmpty
                                    ? 'أدخل الاسم'
                                    : null,
                          ),
                          SizedBox(height: tokens.space3),
                        ],
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'البريد الإلكتروني',
                            prefixIcon: Icon(Icons.email_outlined),
                          ),
                          validator: (value) =>
                              value == null || value.trim().isEmpty
                                  ? 'أدخل البريد الإلكتروني'
                                  : null,
                        ),
                        SizedBox(height: tokens.space3),
                        TextFormField(
                          controller: _passwordController,
                          obscureText: true,
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (_) => _submit(),
                          decoration: const InputDecoration(
                            labelText: 'كلمة المرور',
                            prefixIcon: Icon(Icons.lock_outline),
                          ),
                          validator: (value) =>
                              value == null || value.length < 6
                                  ? 'أدخل كلمة مرور صحيحة'
                                  : null,
                        ),
                        if (_error != null) ...[
                          SizedBox(height: tokens.space4),
                          Text(
                            _error!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.error,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                        SizedBox(height: tokens.space6),
                        FilledButton(
                          onPressed: _isSubmitting ? null : _submit,
                          child: _isSubmitting
                              ? const SizedBox.square(
                                  dimension: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(_isLogin ? 'الدخول' : 'تسجيل الحساب'),
                        ),
                        SizedBox(height: tokens.space3),
                        OutlinedButton(
                          onPressed: _isSubmitting
                              ? null
                              : () => context.go(alternatePath),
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
      ),
    );
  }

  Map<String, String>? get _fromQuery {
    if (widget.from == null || widget.from!.isEmpty) {
      return null;
    }
    return {'from': widget.from!};
  }
}
