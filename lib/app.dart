import 'package:material_ui/material_ui.dart';
import 'package:melody/pages/onboarding_page.dart';
import 'package:melody/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Melody',
      theme: getApplicationTheme(),
      home: const OnboardingPage(),
    );
  }
}
