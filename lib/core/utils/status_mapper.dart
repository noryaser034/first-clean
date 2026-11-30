import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/utils/arabic_text.dart';
import 'package:first_clean/core/utils/label_style.dart';

abstract final class StatusMapper {
  static const _pending = LabelStyle(
    label: 'قيد الانتظار',
    foreground: AppColors.textMuted,
    background: AppColors.greyLight,
  );

  static const _english = {
    'Pending': _pending,
    'InProgress': LabelStyle(
      label: 'جاري التنفيذ',
      foreground: AppColors.primary,
      background: AppColors.primaryLight,
    ),
    'Washing': LabelStyle(
      label: 'قيد الغسيل',
      foreground: AppColors.info,
      background: AppColors.infoLight,
    ),
    'Ironing': LabelStyle(
      label: 'قيد الكي',
      foreground: AppColors.purple,
      background: AppColors.purpleLight,
    ),
    'Ready': LabelStyle(
      label: 'جاهز',
      foreground: AppColors.warning,
      background: AppColors.warningLight,
    ),
    'Delivered': LabelStyle(
      label: 'تم التسليم',
      foreground: AppColors.success,
      background: AppColors.successLight,
    ),
  };

  static final _arabic = {
    for (final style in _english.values)
      ArabicText.normalize(style.label): style,
    ArabicText.normalize('جاري الاستلام'): _pending,
  };

  static LabelStyle style(String statusName) =>
      _english[statusName] ??
      (_arabic[ArabicText.normalize(statusName)] ?? _pending).withLabel(
        statusName,
      );
}
