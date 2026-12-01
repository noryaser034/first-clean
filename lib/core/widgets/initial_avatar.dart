import 'package:first_clean/core/theme/app_colors.dart';
import 'package:flutter/widgets.dart';

class InitialAvatar extends StatelessWidget {
  const InitialAvatar({
    required this.name,
    required this.size,
    required this.style,
    super.key,
  });

  final String name;
  final double size;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.primaryLight,
        shape: BoxShape.circle,
      ),
      child: Text(
        name.trim().characters.take(1).string,
        textScaler: TextScaler.noScaling,
        style: style.copyWith(color: AppColors.primary),
      ),
    );
  }
}
