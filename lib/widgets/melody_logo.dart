import 'package:material_ui/material_ui.dart';
import 'package:melody/theme/app_colors.dart';

class MelodyLogo extends StatelessWidget {
  const MelodyLogo({
    super.key,
    this.color = AppColors.white,
    this.height = 72,
  });

  final Color? color;
  final double height;

  @override
  Widget build(BuildContext context) {
    final logo = Image.asset(
      'assets/icons/melody_logo_accent.png',
      height: height,
      fit: BoxFit.contain,
    );
    final tint = color;
    if (tint == null) {
      return logo;
    }
    return ColorFiltered(
      colorFilter: ColorFilter.mode(tint, BlendMode.srcIn),
      child: logo,
    );
  }
}
