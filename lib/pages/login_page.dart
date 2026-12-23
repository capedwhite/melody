import 'package:material_ui/material_ui.dart';
import 'package:melody/models/account_role.dart';
import 'package:melody/pages/dashboard.dart';
import 'package:melody/pages/signup_page.dart';
import 'package:melody/theme/app_colors.dart';
import 'package:melody/widgets/auth_back_button.dart';
import 'package:melody/widgets/auth_text_field.dart';
import 'package:melody/widgets/google_button.dart';
import 'package:melody/widgets/melody_logo.dart';
import 'package:melody/widgets/onboarding_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.role});

  final AccountRole role;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _rememberMe = true;
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _validateRequired(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Fields cannot be empty';
    }
    return null;
  }

  void _logIn() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => const MyDashboard(),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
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
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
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
                'Welcome back',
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
                controller: _emailController,
                hint: 'Email or username',
                icon: Icons.mail_outline,
                validator: _validateRequired,
              ),
              const SizedBox(height: 14),
              AuthTextField(
                controller: _passwordController,
                hint: 'Password',
                icon: Icons.lock_outline,
                isPassword: true,
                validator: _validateRequired,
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
                label: 'Log In',
                showArrow: false,
                onPressed: _logIn,
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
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
                          builder: (context) => SignUpPage(role: widget.role),
                        ),
                      );
                    },
                    child: const Text(
                      'Sign up',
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
