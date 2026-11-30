import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/utils/label_style.dart';

abstract final class StatusMapper {
  static const _styles = {
    'Pending': LabelStyle(
      label: 'قيد الانتظار',
      foreground: AppColors.textMuted,
      background: AppColors.greyLight,
    ),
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

  static LabelStyle style(String statusName) =>
      _styles[statusName] ??
      LabelStyle(
        label: statusName,
        foreground: AppColors.textMuted,
        background: AppColors.greyLight,
      );
}
