import 'package:material_ui/material_ui.dart';
import 'package:pawcare/pages/onboarding_page.dart';

class SplashscreenPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashscreenPage> createState() => _SplashscreenPageState();
}

class _SplashscreenPageState extends State<SplashscreenPage> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF176B67), Color(0xFFFFFFFF)],
          ),
        ),
        child: Center(
          child: Image.asset(
            'assets/images/pawcare_logo.png',
            width: 200,
            height: 200,
          ),
        ),
      ),
    );
  }
}
