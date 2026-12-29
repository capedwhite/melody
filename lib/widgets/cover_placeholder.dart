import 'package:material_ui/material_ui.dart';
import 'package:melody/theme/app_colors.dart';

class CoverPlaceholder extends StatelessWidget {
  const CoverPlaceholder({
    super.key,
    required this.width,
    required this.height,
    this.imageUrl,
    this.borderRadius = 22,
    this.circle = false,
  });

  final double width;
  final double height;
  final String? imageUrl;
  final double borderRadius;
  final bool circle;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.card,
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: circle ? null : BorderRadius.circular(borderRadius),
      ),
      clipBehavior: Clip.antiAlias,
      child: url == null || url.isEmpty
          ? const ColoredBox(color: AppColors.card)
          : Image.network(
              url,
              width: width,
              height: height,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const ColoredBox(color: AppColors.card),
            ),
    );
  }
}
