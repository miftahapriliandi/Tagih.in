import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/landing_screen.dart';
import 'screens/register_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Keep the app fullscreen so the native splash remains until Flutter UI is ready
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const TagihinApp());
}

class TagihinApp extends StatelessWidget {
  const TagihinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tagihin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: const MaterialColor(
          0xFF8F3333,
          <int, Color>{
            50: Color(0xFFFFEBEE),
            100: Color(0xFFFFCDD2),
            200: Color(0xFFEF9A9A),
            300: Color(0xFFE57373),
            400: Color(0xFFEF5350),
            500: Color(0xFFF44336),
            600: Color(0xFFE53935),
            700: Color(0xFFD32F2F),
            800: Color(0xFFC62828),
            900: Color(0xFFB71C1C),
          },
        ),
        // Match the splash background color to avoid white flashes
        scaffoldBackgroundColor: const Color(0xFF8F3333),
      ),
      home: const SplashScreen(),
      routes: {
        LandingScreen.routeName: (_) => const LandingScreen(),
        RegisterScreen.routeName: (_) => const RegisterScreen(),
        LoginScreen.routeName: (_) => const LoginScreen(),
        HomeScreen.routeName: (_) => const HomeScreen(),
      },
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _goToLanding();
  }

  Future<void> _goToLanding() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, LandingScreen.routeName);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Ensure background color matches splash config
      backgroundColor: const Color(0xFF8F3333),
      body: Center(
        // Show your provided splash image instead of the Flutter logo
        child: Image.asset(
          'assets/images/Splash.png',
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}