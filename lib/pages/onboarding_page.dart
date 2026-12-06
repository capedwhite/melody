import 'package:material_ui/material_ui.dart';
import 'package:melody/pages/onboarding_your_music_page.dart';
import 'package:melody/theme/app_colors.dart';
import 'package:melody/widgets/onboarding_button.dart';
import 'package:melody/widgets/page_indicator.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 12, 28, 24),
          child: Column(
            children: [
              const Expanded(
                child: Image(
                  image: AssetImage('assets/images/first_illustration.png'),
                  fit: BoxFit.contain,
                ),
              ),
              const Text(
                'Discover\nNew Music',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.title,
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  height: 1.15,
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Explore a world of songs, discover\nnew artists and create your playlists.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.subtitle,
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 28),
              const PageIndicator(
                count: 3,
                activeIndex: 0,
              ),
              const SizedBox(height: 32),
              OnboardingButton(
                label: 'Next',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => const OnboardingYourMusicPage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
