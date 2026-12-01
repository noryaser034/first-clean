import 'package:first_clean/core/theme/app_colors.dart';
import 'package:flutter/painting.dart';

abstract final class AppTextStyles {
  static const fontFamily = 'Cairo';

  static const _base = TextStyle(
    fontFamily: fontFamily,
    height: 1.5,
    leadingDistribution: TextLeadingDistribution.even,
    color: AppColors.text,
  );

  static final display = _bold(34);
  static final avatar = _bold(30);
  static final h1Large = _bold(26);
  static final h1 = _bold(24);
  static final h2 = _bold(22);
  static final totalAmount = _bold(22).copyWith(height: 1.2);
  static final stat = _bold(20);
  static final profileName = _bold(19);
  static final h3 = _bold(18);
  static final price = _bold(17);
  static final title = _bold(16);
  static final bodyStrong = _bold(15);
  static final bodySmallStrong = _bold(14);
  static final labelStrong = _bold(13);
  static final captionStrong = _bold(12);
  static final tinyStrong = _bold(11);

  static final rowTitle = _semiBold(14);
  static final label = _semiBold(13).copyWith(color: AppColors.textMuted);

  static final captionLabel = _semiBold(12)
      .copyWith(color: AppColors.textMuted);

  static final tagline = _regular(16);
  static final body = _regular(15);
  static final bodySmall = _regular(14);
  static final bodyMeta = _regular(13);
  static final caption = _regular(12).copyWith(color: AppColors.textMuted);
  static final tiny = _regular(11).copyWith(color: AppColors.textMuted);

  static TextStyle _bold(double size) =>
      _base.copyWith(fontSize: size, fontWeight: FontWeight.w700);

  static TextStyle _semiBold(double size) =>
      _base.copyWith(fontSize: size, fontWeight: FontWeight.w600);

  static TextStyle _regular(double size) =>
      _base.copyWith(fontSize: size, fontWeight: FontWeight.w400);
}
