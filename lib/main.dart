import 'package:flutter/material.dart';
import 'screens/sign_in_screen.dart';
import 'screens/create_account_screen.dart';
import 'screens/recovery_password_screen.dart'; // updated import
import 'theme/app_theme.dart';

void main() {
  runApp(AuthUiDemoApp());
}

class AuthUiDemoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auth UI Demo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: SignInScreen.routeName,
      routes: {
        SignInScreen.routeName: (_) => SignInScreen(),
        CreateAccountScreen.routeName: (_) => CreateAccountScreen(),
        RecoveryPasswordScreen.routeName: (_) => RecoveryPasswordScreen(),
      },
    );
  }
}
