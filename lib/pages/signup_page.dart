import 'package:material_ui/material_ui.dart';
import 'package:melody/models/account_role.dart';
import 'package:melody/pages/login_page.dart';
import 'package:melody/theme/app_colors.dart';
import 'package:melody/widgets/auth_back_button.dart';
import 'package:melody/widgets/auth_text_field.dart';
import 'package:melody/widgets/google_button.dart';
import 'package:melody/widgets/melody_logo.dart';
import 'package:melody/widgets/onboarding_button.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key, required this.role});

  final AccountRole role;

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  bool _rememberMe = true;
  final _usernameKey = GlobalKey<AuthTextFieldState>();
  final _emailKey = GlobalKey<AuthTextFieldState>();
  final _stageNameKey = GlobalKey<AuthTextFieldState>();
  final _passwordKey = GlobalKey<AuthTextFieldState>();
  final _confirmPasswordKey = GlobalKey<AuthTextFieldState>();

  bool _fieldsAreFilled() {
    final checks = <bool>[
      _usernameKey.currentState?.validate() ?? false,
      _emailKey.currentState?.validate() ?? false,
      _passwordKey.currentState?.validate() ?? false,
      _confirmPasswordKey.currentState?.validate() ?? false,
    ];
    if (widget.role == AccountRole.artist) {
      checks.add(_stageNameKey.currentState?.validate() ?? false);
    }
    return checks.every((isFilled) => isFilled);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body:Stack(
       children: [
         Container(
           height:170,
           width:double.infinity,
           decoration: const BoxDecoration(
             color: AppColors.accent,
             borderRadius: BorderRadius.only(
               bottomLeft: Radius.circular(170),
               bottomRight: Radius.circular(170),
             )
           ),
      ),

        SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Center(
                child: MelodyLogo(
                  color: AppColors.white,
                  height: 36,
                ),
              ),
              const SizedBox(height: 100),
              const Text(
                'Create Your Account',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.title,
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  height: 1.15,
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 28),
              AuthTextField(
                key: _usernameKey,
                hint: 'Username',
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 14),
              AuthTextField(
                key: _emailKey,
                hint: 'Email',
                icon: Icons.mail_outline,
              ),
              if (widget.role == AccountRole.artist) ...[
                const SizedBox(height: 14),
                AuthTextField(
                  key: _stageNameKey,
                  hint: 'Artist stage name',
                  icon: Icons.mic_none_outlined,
                ),
              ],
              const SizedBox(height: 14),
              AuthTextField(
                key: _passwordKey,
                hint: 'Password',
                icon: Icons.lock_outline,
                isPassword: true,
              ),
              const SizedBox(height: 14),
              AuthTextField(
                key: _confirmPasswordKey,
                hint: 'Confirm Password',
                icon: Icons.lock_outline,
                isPassword: true,
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Checkbox(
                      value: _rememberMe,
                      onChanged: (value) {
                        setState(() => _rememberMe = value ?? false);
                      },
                      activeColor: AppColors.accent,
                      checkColor: AppColors.white,
                      side: const BorderSide(
                        color: AppColors.accent,
                        width: 1.6,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Remember me',
                    style: TextStyle(
                      color: AppColors.title,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      'Forgot password?',
                      style: TextStyle(
                        color: AppColors.subtitle,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              OnboardingButton(
                label: 'Sign Up',
                showArrow: false,
                onPressed: _fieldsAreFilled,
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already Have an Account? ',
                    style: TextStyle(
                      color: AppColors.subtitle,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (context) => LoginPage(role: widget.role),
                        ),
                      );
                    },
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        color: AppColors.link,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              const Row(
                children: [
                  Expanded(
                    child: Divider(color: AppColors.line, thickness: 1),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      'Or continue with',
                      style: TextStyle(
                        color: AppColors.subtitle,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(color: AppColors.line, thickness: 1),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              const Center(child: GoogleButton()),
            ],
          ),
        ),
            const Align(
              alignment: Alignment.topLeft,
              child: AuthBackButton(),
            ),
          ],
        ),
      ),
      ],
      ),
    );
  }
}
