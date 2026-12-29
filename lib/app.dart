import 'package:material_ui/material_ui.dart';
// import 'package:pawcare/pages/dashboard_page.dart';
import 'package:pawcare/pages/splashscreen_page.dart';
import 'package:pawcare/theme/app_theme.dart';

//Hot reload
//Hot restart
class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // app themee
      theme: AppTheme.lightTheme,
      home: const SplashscreenPage(),
    );
  }
}
