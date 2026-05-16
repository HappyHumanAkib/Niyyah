import 'package:flutter/material.dart';
import 'routes.dart';
import '../screens/splash_screen.dart';
import '../screens/auth_screens.dart';
import '../screens/home_screen.dart';

class NiyyahApp extends StatelessWidget {
  const NiyyahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Niyyah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5E35B1)),
        scaffoldBackgroundColor: const Color(0xFFF7F3FF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black87),
          titleTextStyle: TextStyle(
            color: Colors.black87,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(color: Colors.black87),
        ),
      ),
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.loginChoice: (context) => const LoginChoiceScreen(),
        AppRoutes.loginEmail: (context) => const LoginEmailScreen(),
        AppRoutes.loginPhone: (context) => const LoginPhoneScreen(),
        AppRoutes.createAccountEmail: (context) => const CreateAccountEmailScreen(),
        AppRoutes.createPassword: (context) => const CreatePasswordScreen(),
        AppRoutes.forgotPasswordEmail: (context) => const ForgotPasswordEmailScreen(),
        AppRoutes.forgotPasswordPhone: (context) => const ForgotPasswordPhoneScreen(),
        AppRoutes.verifyEmail: (context) => const VerifyEmailScreen(),
        AppRoutes.verifyNumber: (context) => const VerifyNumberScreen(),
        AppRoutes.success: (context) => const SuccessAlertScreen(),
        AppRoutes.home: (context) => const HomeScreen(),
      },
    );
  }
}
