import 'package:material_ui/material_ui.dart';
import 'package:melody/theme/app_colors.dart';

/// Empty image slot that keeps the layout size.
/// Replace the inner [ColoredBox] with the real image later, for example:
/// Image.network(imageUrl) or Image.asset('assets/images/...').
class CoverPlaceholder extends StatelessWidget {
  const CoverPlaceholder({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 14,
    this.circle = false,
  });

  final double width;
  final double height;
  final double borderRadius;
  final bool circle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.card,
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: circle ? null : BorderRadius.circular(borderRadius),
      ),
      clipBehavior: Clip.antiAlias,
      // Replace this empty box with the image.
      child: const ColoredBox(color: AppColors.card),
    );
  }
}
