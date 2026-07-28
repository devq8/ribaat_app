import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/api/ribaat_api.dart';
import '../../core/auth/auth_controller.dart';
import 'auth_design.dart';

enum AuthPageMode { login, register }

class AuthPage extends StatefulWidget {
  const AuthPage({super.key, required this.mode, this.from});

  final AuthPageMode mode;
  final String? from;

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _cityController = TextEditingController();

  RegistrationOptions? _registrationOptions;
  RegistrationChoice? _gender;
  RegistrationChoice? _nationality;
  RegistrationChoice? _phoneCountryCode;
  RegistrationChoice? _country;
  DateTime? _dateOfBirth;
  bool _isSubmitting = false;
  bool _agreedToTerms = false;
  bool _loadingOptions = false;
  String? _optionsError;
  String? _submissionError;

  bool get _isLogin => widget.mode == AuthPageMode.login;

  @override
  void initState() {
    super.initState();
    if (!_isLogin) {
      _loadRegistrationOptions();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  Future<void> _loadRegistrationOptions() async {
    setState(() {
      _loadingOptions = true;
      _optionsError = null;
    });
    try {
      final options =
          await context.read<RibaatApiDataSource>().registrationOptions();
      if (!mounted) return;
      setState(() => _registrationOptions = options);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _optionsError =
            'تعذر تحميل خيارات الملف الشخصي. يمكنك المحاولة لاحقاً.';
      });
    } finally {
      if (mounted) setState(() => _loadingOptions = false);
    }
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!_isLogin && !_agreedToTerms) return;

    setState(() {
      _isSubmitting = true;
      _submissionError = null;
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
              gender: _gender?.value,
              dateOfBirth: _dateOfBirth,
              nationality: _nationality?.value,
              phoneCountryCode: _phoneCountryCode?.value,
              phone: _phoneController.text,
              country: _country?.value,
              city: _cityController.text,
            );
      if (!mounted) return;
      context.read<AuthController>().signInWithSession(session);
      context.go(_destination);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _submissionError = _isLogin
            ? 'البريد الإلكتروني أو كلمة المرور غير صحيحة. يرجى المحاولة مرة أخرى.'
            : 'تعذر إنشاء الحساب. تحقق من البيانات أو اتصال الخادم.';
      });
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  String get _destination =>
      widget.from?.isNotEmpty == true ? widget.from! : '/dashboard';

  String _switchPath(AuthPageMode mode) {
    final path = mode == AuthPageMode.login ? '/login' : '/register';
    if (widget.from == null || widget.from!.isEmpty) return path;
    return Uri(path: path, queryParameters: {'from': widget.from}).toString();
  }

  Future<void> _chooseOption({
    required String title,
    required List<RegistrationChoice> options,
    required ValueChanged<RegistrationChoice> onSelected,
  }) async {
    final selected = await showDialog<RegistrationChoice>(
      context: context,
      builder: (context) {
        var query = '';
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final filtered = options
                .where((option) => option.label.toLowerCase().contains(query))
                .toList();
            return AlertDialog(
              title: Text(title),
              content: SizedBox(
                width: 420,
                height: 440,
                child: Column(
                  children: [
                    TextField(
                      autofocus: true,
                      decoration: const InputDecoration(
                        hintText: 'ابحث',
                        prefixIcon: Icon(Icons.search),
                      ),
                      onChanged: (value) => setDialogState(
                          () => query = value.trim().toLowerCase()),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: ListView.builder(
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final option = filtered[index];
                          return ListTile(
                            title: Text(option.label),
                            onTap: () => Navigator.of(context).pop(option),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
    if (selected != null && mounted) {
      setState(() => onSelected(selected));
    }
  }

  Future<void> _chooseDate() async {
    final today = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      locale: const Locale('ar'),
      initialDate: _dateOfBirth ?? DateTime(today.year - 18),
      firstDate: DateTime(1900),
      lastDate: today,
      helpText: 'اختر تاريخ الميلاد',
    );
    if (selected != null && mounted) setState(() => _dateOfBirth = selected);
  }

  void _setTermsAccepted(bool value) {
    setState(() => _agreedToTerms = value);
  }

  @override
  Widget build(BuildContext context) {
    final colors = AuthPalette.of(context);
    return Scaffold(
      backgroundColor: colors.page,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final split = constraints.maxWidth >= 900;
          final form = _AuthForm(page: this, colors: colors, split: split);
          if (!split) {
            return SafeArea(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 48),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: form,
                  ),
                ),
              ),
            );
          }
          return Row(
            children: [
              Expanded(child: AuthBrandPanel(colors: colors)),
              Expanded(
                child: SingleChildScrollView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 64, vertical: 56),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 400),
                      child: form,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AuthForm extends StatelessWidget {
  const _AuthForm(
      {required this.page, required this.colors, required this.split});

  final _AuthPageState page;
  final AuthPalette colors;
  final bool split;

  @override
  Widget build(BuildContext context) {
    final isLogin = page._isLogin;
    return Form(
      key: page._formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!split) ...[
            Center(
              child: Image.asset(
                'assets/branding/ribaat-mark.png',
                width: 150,
                fit: BoxFit.contain,
                color: Theme.of(context).brightness == Brightness.dark
                    ? colors.text
                    : null,
                colorBlendMode: BlendMode.srcIn,
              ),
            ),
            const SizedBox(height: 10),
          ],
          Text(
            isLogin ? 'تسجيل الدخول' : 'تسجيل حساب جديد',
            textAlign: TextAlign.center,
            style: AuthType.heading(colors),
          ),
          const SizedBox(height: 6),
          Text(
            isLogin
                ? 'أهلاً بعودتك إلى رباط الحنابلة'
                : 'أنشئ حسابك للبدء في رحلتك العلمية',
            textAlign: TextAlign.center,
            style: AuthType.small(colors).copyWith(fontSize: 14),
          ),
          const SizedBox(height: 18),
          if (!isLogin) ...[
            AuthLabeledField(
              colors: colors,
              label: 'الاسم الكامل',
              hintText: 'الاسم كما سيظهر في الشهادة',
              controller: page._nameController,
              textInputAction: TextInputAction.next,
              validator: _required('أدخل الاسم الكامل'),
            ),
            const SizedBox(height: 18),
          ],
          AuthLabeledField(
            colors: colors,
            label: 'البريد الإلكتروني',
            hintText: 'name@example.com',
            controller: page._emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            textDirection: TextDirection.ltr,
            validator: _emailValidator,
          ),
          const SizedBox(height: 18),
          AuthPasswordField(
            colors: colors,
            label: 'كلمة المرور',
            hintText: isLogin ? '••••••••' : '8 أحرف على الأقل',
            controller: page._passwordController,
            textInputAction:
                isLogin ? TextInputAction.done : TextInputAction.next,
            onFieldSubmitted: isLogin ? (_) => page._submit() : null,
            helperText: isLogin ? null : '8 أحرف على الأقل',
            trailingLabel: isLogin
                ? _DisabledTextLink(colors: colors, label: 'نسيت كلمة المرور؟')
                : null,
            validator: (value) {
              if (value == null || value.length < 8) {
                return isLogin
                    ? 'أدخل كلمة مرور صحيحة'
                    : 'يجب ألا تقل كلمة المرور عن 8 أحرف';
              }
              return null;
            },
          ),
          if (!isLogin) ...[
            const SizedBox(height: 18),
            AuthPasswordField(
              colors: colors,
              label: 'تأكيد كلمة المرور',
              hintText: 'أعد إدخال كلمة المرور',
              controller: page._confirmPasswordController,
              textInputAction: TextInputAction.next,
              validator: (value) => value != page._passwordController.text
                  ? 'كلمتا المرور غير متطابقتين'
                  : null,
            ),
            const SizedBox(height: 18),
            _ProfileFields(page: page, colors: colors),
            const SizedBox(height: 12),
            _TermsCheckbox(page: page, colors: colors),
          ],
          if (page._submissionError != null) ...[
            const SizedBox(height: 18),
            AuthErrorBanner(colors: colors, message: page._submissionError!),
          ],
          const SizedBox(height: 18),
          AuthPrimaryButton(
            colors: colors,
            label: isLogin ? 'تسجيل الدخول' : 'تسجيل',
            loadingLabel: isLogin ? 'جارٍ الدخول...' : 'جارٍ إنشاء الحساب...',
            isLoading: page._isSubmitting,
            onPressed: !isLogin && !page._agreedToTerms ? null : page._submit,
          ),
          const SizedBox(height: 18),
          _OrDivider(colors: colors),
          const SizedBox(height: 18),
          AuthSocialButtons(
            colors: colors,
            action: isLogin ? 'تسجيل الدخول' : 'إنشاء حساب',
          ),
          const SizedBox(height: 18),
          Center(
            child: Wrap(
              children: [
                Text(
                  isLogin ? 'ليس لديك حساب؟ ' : 'لديك حساب بالفعل؟ ',
                  style: AuthType.small(colors).copyWith(
                    fontSize: 14,
                    color: colors.secondaryText,
                  ),
                ),
                InkWell(
                  onTap: page._isSubmitting
                      ? null
                      : () => context.go(
                            page._switchPath(
                              isLogin
                                  ? AuthPageMode.register
                                  : AuthPageMode.login,
                            ),
                          ),
                  child: Text(
                    isLogin ? 'سجل الآن' : 'سجل الدخول',
                    style: AuthType.small(colors).copyWith(
                      fontSize: 14,
                      color: colors.link,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileFields extends StatelessWidget {
  const _ProfileFields({required this.page, required this.colors});

  final _AuthPageState page;
  final AuthPalette colors;

  @override
  Widget build(BuildContext context) {
    final options = page._registrationOptions;
    if (page._loadingOptions) {
      return const Center(
          child: Padding(
              padding: EdgeInsets.all(8), child: CircularProgressIndicator()));
    }
    if (page._optionsError != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(page._optionsError!,
              style: AuthType.small(colors).copyWith(color: colors.danger)),
          TextButton(
              onPressed: page._loadRegistrationOptions,
              child: const Text('إعادة المحاولة')),
        ],
      );
    }
    if (options == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AuthChoiceField(
          colors: colors,
          label: 'الجنس (اختياري)',
          hintText: 'اختر الجنس',
          valueText: page._gender?.label,
          onTap: () => page._chooseOption(
            title: 'اختر الجنس',
            options: options.genders,
            onSelected: (value) => page._gender = value,
          ),
        ),
        const SizedBox(height: 18),
        AuthChoiceField(
          colors: colors,
          label: 'تاريخ الميلاد (اختياري)',
          hintText: 'اختر تاريخ الميلاد',
          valueText:
              page._dateOfBirth == null ? null : _dateText(page._dateOfBirth!),
          onTap: page._chooseDate,
        ),
        const SizedBox(height: 18),
        AuthChoiceField(
          colors: colors,
          label: 'الجنسية (اختياري)',
          hintText: 'اختر الجنسية',
          valueText: page._nationality?.label,
          onTap: () => page._chooseOption(
            title: 'اختر الجنسية',
            options: options.countries,
            onSelected: (value) => page._nationality = value,
          ),
        ),
        const SizedBox(height: 18),
        AuthChoiceField(
          colors: colors,
          label: 'رمز الدولة (اختياري)',
          hintText: 'اختر رمز الدولة',
          valueText: page._phoneCountryCode?.label,
          onTap: () => page._chooseOption(
            title: 'اختر رمز الدولة',
            options: options.phoneCountryCodes,
            onSelected: (value) => page._phoneCountryCode = value,
          ),
        ),
        const SizedBox(height: 18),
        AuthLabeledField(
          colors: colors,
          label: 'رقم الهاتف (اختياري)',
          hintText: '90000000',
          controller: page._phoneController,
          keyboardType: TextInputType.phone,
          textDirection: TextDirection.ltr,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 18),
        AuthChoiceField(
          colors: colors,
          label: 'الدولة (اختياري)',
          hintText: 'اختر الدولة',
          valueText: page._country?.label,
          onTap: () => page._chooseOption(
            title: 'اختر الدولة',
            options: options.countries,
            onSelected: (value) => page._country = value,
          ),
        ),
        const SizedBox(height: 18),
        AuthLabeledField(
          colors: colors,
          label: 'المدينة (اختياري)',
          hintText: 'المدينة',
          controller: page._cityController,
          textInputAction: TextInputAction.next,
        ),
      ],
    );
  }
}

class _TermsCheckbox extends StatelessWidget {
  const _TermsCheckbox({required this.page, required this.colors});

  final _AuthPageState page;
  final AuthPalette colors;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: page._agreedToTerms,
            activeColor: colors.button,
            onChanged: (value) => page._setTermsAccepted(value ?? false),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Semantics(
            enabled: false,
            label: 'الشروط وسياسة الخصوصية غير متاحة حالياً',
            child: Opacity(
              opacity: .65,
              child: Text(
                'أوافق على الشروط وسياسة الخصوصية',
                style: AuthType.body(colors).copyWith(fontSize: 14),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _DisabledTextLink extends StatelessWidget {
  const _DisabledTextLink({required this.colors, required this.label});

  final AuthPalette colors;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      enabled: false,
      label: '$label — غير متاح حالياً',
      child: Opacity(
        opacity: .5,
        child: Text(
          label,
          style:
              AuthType.small(colors).copyWith(fontSize: 12, color: colors.link),
        ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider({required this.colors});

  final AuthPalette colors;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: colors.borderSubtle)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text('أو', style: AuthType.small(colors)),
        ),
        Expanded(child: Container(height: 1, color: colors.borderSubtle)),
      ],
    );
  }
}

String? Function(String?) _required(String message) => (value) {
      if (value == null || value.trim().isEmpty) return message;
      return null;
    };

String? _emailValidator(String? value) {
  if (value == null || value.trim().isEmpty) return 'أدخل البريد الإلكتروني';
  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value.trim())) {
    return 'أدخل بريداً إلكترونياً صحيحاً';
  }
  return null;
}

String _dateText(DateTime date) {
  String twoDigits(int value) => value.toString().padLeft(2, '0');
  return '${date.year}-${twoDigits(date.month)}-${twoDigits(date.day)}';
}
