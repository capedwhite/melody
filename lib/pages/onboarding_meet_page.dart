import 'package:material_ui/material_ui.dart';
import 'package:melody/models/account_role.dart';
import 'package:melody/pages/signup_page.dart';
import 'package:melody/theme/app_colors.dart';
import 'package:melody/widgets/auth_back_button.dart';
import 'package:melody/widgets/role_option_card.dart';

class OnboardingMeetPage extends StatelessWidget {
  const OnboardingMeetPage({super.key});

  static const String routeName = AuthBackButton.roleRouteName;

  void _openSignUp(BuildContext context, AccountRole role) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => SignUpPage(role: role),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 36, 24, 24),
          child: Column(
            children: [
              const Text(
                'Nice to meet\nyou!',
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
                'Before you create your account, tell us\nhow you want to use Melody.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.subtitle,
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 32),
              RoleOptionCard(
                title: 'User',
                description:
                    'Listen to your favorite songs, discover new artists and more.',
                onPressed: () => _openSignUp(context, AccountRole.user),
              ),
              const SizedBox(height: 16),
              RoleOptionCard(
                title: 'Artist',
                description:
                    'Share your music, reach new listeners and grow your audience.',
                onPressed: () => _openSignUp(context, AccountRole.artist),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
