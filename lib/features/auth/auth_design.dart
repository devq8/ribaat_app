import 'package:flutter/material.dart';

class AuthPalette {
  const AuthPalette._({
    required this.page,
    required this.card,
    required this.sunken,
    required this.brandStrong,
    required this.borderSubtle,
    required this.border,
    required this.text,
    required this.secondaryText,
    required this.mutedText,
    required this.link,
    required this.danger,
    required this.dangerBackground,
    required this.button,
    required this.buttonPressed,
    required this.onButton,
  });

  factory AuthPalette.of(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }

  static const light = AuthPalette._(
    page: Color(0xFFFBF9F3),
    card: Color(0xFFFFFEFA),
    sunken: Color(0xFFEFEADB),
    brandStrong: Color(0xFF3E4E32),
    borderSubtle: Color(0xFFE2DAC5),
    border: Color(0xFFC9BFA6),
    text: Color(0xFF211F19),
    secondaryText: Color(0xFF635C48),
    mutedText: Color(0xFF82795F),
    link: Color(0xFF4F6140),
    danger: Color(0xFFA6473B),
    dangerBackground: Color(0xFFF4E3DF),
    button: Color(0xFF607247),
    buttonPressed: Color(0xFF4F6140),
    onButton: Color(0xFFFFFEFA),
  );

  static const dark = AuthPalette._(
    page: Color(0xFF201E18),
    card: Color(0xFF2B2820),
    sunken: Color(0xFF1B1913),
    brandStrong: Color(0xFF55663F),
    borderSubtle: Color(0xFF3A362C),
    border: Color(0xFF4A4536),
    text: Color(0xFFEDE6D6),
    secondaryText: Color(0xFFC4B99F),
    mutedText: Color(0xFF93876C),
    link: Color(0xFFA9BE8F),
    danger: Color(0xFFD98A7C),
    dangerBackground: Color(0xFF3C2420),
    button: Color(0xFF7C9161),
    buttonPressed: Color(0xFF94A87A),
    onButton: Color(0xFFF7F3E7),
  );

  final Color page;
  final Color card;
  final Color sunken;
  final Color brandStrong;
  final Color borderSubtle;
  final Color border;
  final Color text;
  final Color secondaryText;
  final Color mutedText;
  final Color link;
  final Color danger;
  final Color dangerBackground;
  final Color button;
  final Color buttonPressed;
  final Color onButton;
}

class AuthType {
  static TextStyle heading(AuthPalette colors) => TextStyle(
        fontFamily: 'Amiri',
        fontSize: 36,
        fontWeight: FontWeight.w700,
        height: 1.25,
        color: colors.text,
      );

  static TextStyle body(AuthPalette colors) => TextStyle(
        fontFamily: 'IBMPlexSansArabic',
        fontSize: 16,
        height: 1.55,
        color: colors.text,
      );

  static TextStyle label(AuthPalette colors) => TextStyle(
        fontFamily: 'IBMPlexSansArabic',
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: colors.text,
      );

  static TextStyle small(AuthPalette colors) => TextStyle(
        fontFamily: 'IBMPlexSansArabic',
        fontSize: 12,
        height: 1.55,
        color: colors.mutedText,
      );
}

class AuthBrandPanel extends StatelessWidget {
  const AuthBrandPanel({super.key, required this.colors});

  final AuthPalette colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: colors.brandStrong,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 44, vertical: 56),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _BrandImage(
            asset: 'assets/branding/ribaat-mark.png',
            width: 300,
            tint: Colors.white,
          ),
          const SizedBox(height: 26),
          _BrandImage(
            asset: 'assets/branding/ribaat-wordmark.png',
            width: 300,
            tint: Colors.white,
          ),
          const SizedBox(height: 26),
          Container(
            width: 40,
            height: 2,
            color: Colors.white.withValues(alpha: .35),
          ),
          const SizedBox(height: 26),
          Text(
            'مدرسة شرعية تأصيلية لدراسة المتون العلمية على منهج السلف',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Amiri',
              fontSize: 28,
              height: 1.9,
              color: Colors.white.withValues(alpha: .92),
            ),
          ),
          const SizedBox(height: 26),
          Text(
            'قرآن · حديث · سيرة · فقه · عقيدة',
            style: TextStyle(
              fontFamily: 'IBMPlexSansArabic',
              fontSize: 14,
              color: Colors.white.withValues(alpha: .6),
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandImage extends StatelessWidget {
  const _BrandImage({
    required this.asset,
    required this.width,
    required this.tint,
  });

  final String asset;
  final double width;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      width: width,
      fit: BoxFit.contain,
      color: tint,
      colorBlendMode: BlendMode.srcIn,
    );
  }
}

class AuthLabeledField extends StatelessWidget {
  const AuthLabeledField({
    super.key,
    required this.colors,
    required this.label,
    required this.controller,
    this.hintText,
    this.keyboardType,
    this.textDirection,
    this.validator,
    this.textInputAction,
    this.onFieldSubmitted,
  });

  final AuthPalette colors;
  final String label;
  final TextEditingController controller;
  final String? hintText;
  final TextInputType? keyboardType;
  final TextDirection? textDirection;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: AuthType.label(colors)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textDirection: textDirection,
          textInputAction: textInputAction,
          validator: validator,
          onFieldSubmitted: onFieldSubmitted,
          style: AuthType.body(colors),
          decoration: _inputDecoration(colors, hintText: hintText),
        ),
      ],
    );
  }
}

class AuthPasswordField extends StatefulWidget {
  const AuthPasswordField({
    super.key,
    required this.colors,
    required this.label,
    required this.controller,
    this.hintText,
    this.validator,
    this.trailingLabel,
    this.textInputAction,
    this.onFieldSubmitted,
    this.helperText,
  });

  final AuthPalette colors;
  final String label;
  final TextEditingController controller;
  final String? hintText;
  final String? Function(String?)? validator;
  final Widget? trailingLabel;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onFieldSubmitted;
  final String? helperText;

  @override
  State<AuthPasswordField> createState() => _AuthPasswordFieldState();
}

class _AuthPasswordFieldState extends State<AuthPasswordField> {
  bool _visible = false;

  @override
  Widget build(BuildContext context) {
    final colors = widget.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Text(widget.label, style: AuthType.label(colors))),
            if (widget.trailingLabel != null) widget.trailingLabel!,
          ],
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: widget.controller,
          obscureText: !_visible,
          textInputAction: widget.textInputAction,
          validator: widget.validator,
          onFieldSubmitted: widget.onFieldSubmitted,
          style: AuthType.body(colors),
          decoration: _inputDecoration(
            colors,
            hintText: widget.hintText,
            suffixIcon: SizedBox(
              width: 44,
              height: 44,
              child: IconButton(
                tooltip: _visible ? 'إخفاء كلمة المرور' : 'إظهار كلمة المرور',
                onPressed: () => setState(() => _visible = !_visible),
                icon: Icon(
                  _visible
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 18,
                  color: colors.mutedText,
                ),
              ),
            ),
          ),
        ),
        if (widget.helperText != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(widget.helperText!, style: AuthType.small(colors)),
          ),
      ],
    );
  }
}

class AuthChoiceField extends StatelessWidget {
  const AuthChoiceField({
    super.key,
    required this.colors,
    required this.label,
    required this.hintText,
    required this.valueText,
    required this.onTap,
  });

  final AuthPalette colors;
  final String label;
  final String hintText;
  final String? valueText;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final text = valueText ?? hintText;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: AuthType.label(colors)),
        const SizedBox(height: 6),
        Semantics(
          button: true,
          enabled: onTap != null,
          child: Material(
            color: colors.card,
            borderRadius: BorderRadius.circular(10),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                constraints: const BoxConstraints(minHeight: 44),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  border: Border.all(color: colors.border),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        text,
                        style: AuthType.body(colors).copyWith(
                          color: valueText == null
                              ? colors.mutedText
                              : colors.text,
                        ),
                      ),
                    ),
                    Icon(Icons.keyboard_arrow_down, color: colors.mutedText),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class AuthPrimaryButton extends StatelessWidget {
  const AuthPrimaryButton({
    super.key,
    required this.colors,
    required this.label,
    required this.loadingLabel,
    required this.isLoading,
    required this.onPressed,
  });

  final AuthPalette colors;
  final String label;
  final String loadingLabel;
  final bool isLoading;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.button,
          disabledBackgroundColor: colors.button.withValues(alpha: .5),
          foregroundColor: colors.onButton,
          elevation: 0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: isLoading
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      color: colors.onButton,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(loadingLabel),
                ],
              )
            : Text(label),
      ),
    );
  }
}

class AuthErrorBanner extends StatelessWidget {
  const AuthErrorBanner(
      {super.key, required this.colors, required this.message});

  final AuthPalette colors;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: colors.dangerBackground,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colors.danger),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.error_outline, size: 16, color: colors.danger),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: AuthType.body(colors).copyWith(
                fontSize: 14,
                color: colors.danger,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AuthSocialButtons extends StatelessWidget {
  const AuthSocialButtons(
      {super.key, required this.colors, required this.action});

  final AuthPalette colors;
  final String action;

  @override
  Widget build(BuildContext context) {
    Widget button(String provider, Widget icon) {
      return Semantics(
        button: true,
        enabled: false,
        label: '$action بواسطة $provider — غير متاح حالياً',
        child: Opacity(
          opacity: .5,
          child: IgnorePointer(
            child: SizedBox(
              width: 52,
              height: 52,
              child: Material(
                color: colors.card,
                shape: CircleBorder(side: BorderSide(color: colors.border)),
                child: Center(child: icon),
              ),
            ),
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        button('Google',
            const Icon(Icons.g_mobiledata, size: 28, color: Color(0xFF4285F4))),
        const SizedBox(width: 16),
        button('Apple', Icon(Icons.apple, size: 26, color: colors.text)),
        const SizedBox(width: 16),
        button('Facebook',
            const Icon(Icons.facebook, size: 26, color: Color(0xFF1877F2))),
      ],
    );
  }
}

InputDecoration _inputDecoration(
  AuthPalette colors, {
  String? hintText,
  Widget? suffixIcon,
}) {
  OutlineInputBorder border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: color),
      );
  return InputDecoration(
    hintText: hintText,
    hintStyle: AuthType.body(colors).copyWith(color: colors.mutedText),
    filled: true,
    fillColor: colors.card,
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    constraints: const BoxConstraints(minHeight: 44),
    suffixIcon: suffixIcon,
    border: border(colors.border),
    enabledBorder: border(colors.border),
    focusedBorder: border(colors.button),
    errorBorder: border(colors.danger),
    focusedErrorBorder: border(colors.danger),
    errorStyle: AuthType.small(colors).copyWith(color: colors.danger),
  );
}
