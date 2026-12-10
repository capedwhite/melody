import 'package:material_ui/material_ui.dart';
import 'package:melody/theme/app_colors.dart';

class AuthBackButton extends StatelessWidget {
  const AuthBackButton({super.key});

  static const String roleRouteName = '/choose-role';

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        Navigator.of(context).popUntil(
          (route) =>
              route.settings.name == roleRouteName || route.isFirst,
        );
      },
      icon: const Icon(
        Icons.arrow_back,
        color: AppColors.white,
      ),
    );
  }
}
