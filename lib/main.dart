import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'core/api/ribaat_api.dart';
import 'core/auth/auth_controller.dart';
import 'router.dart';
import 'theme/ribaat_theme.dart';
import 'util/client.dart';

void main() {
  runApp(const RibaatApp());
}

class RibaatApp extends StatefulWidget {
  const RibaatApp({
    super.key,
    this.authController,
    this.api,
    this.initialLocation,
  });

  final AuthController? authController;
  final RibaatApiDataSource? api;
  final String? initialLocation;

  @override
  State<RibaatApp> createState() => _RibaatAppState();
}

class _RibaatAppState extends State<RibaatApp> {
  late final AuthController _authController;
  late final RibaatApiClient _apiClient;
  late final RibaatApiDataSource _api;
  late final GoRouter _router;
  late final bool _ownsAuthController;

  @override
  void initState() {
    super.initState();
    _ownsAuthController = widget.authController == null;
    _authController = widget.authController ?? AuthController.guest();
    _apiClient =
        RibaatApiClient(tokenProvider: () => _authController.accessToken);
    _api = widget.api ?? RibaatApi(_apiClient);
    _router = createRibaatRouter(
      authController: _authController,
      initialLocation: widget.initialLocation,
    );
  }

  @override
  void dispose() {
    _router.dispose();
    if (_ownsAuthController) {
      _authController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthController>.value(value: _authController),
        Provider<RibaatApiDataSource>.value(value: _api),
      ],
      child: MaterialApp.router(
        title: 'رباط الحنابلة',
        debugShowCheckedModeBanner: false,
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        theme: RibaatTheme.light,
        darkTheme: RibaatTheme.dark,
        themeMode: ThemeMode.system,
        routerConfig: _router,
        builder: (context, child) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: child ?? const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
