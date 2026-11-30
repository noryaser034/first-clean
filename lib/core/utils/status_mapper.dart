import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/utils/arabic_text.dart';
import 'package:first_clean/core/utils/label_style.dart';

abstract final class StatusMapper {
  static const pending = 'Pending';
  static const inProgress = 'InProgress';
  static const washing = 'Washing';
  static const ironing = 'Ironing';
  static const ready = 'Ready';
  static const delivered = 'Delivered';

  static const _pickup = 'جاري الاستلام';

  static const _unknown = LabelStyle(
    label: 'قيد الانتظار',
    foreground: AppColors.textMuted,
    background: AppColors.greyLight,
  );

  static const _styles = {
    pending: _unknown,
    inProgress: LabelStyle(
      label: 'جاري التنفيذ',
      foreground: AppColors.primary,
      background: AppColors.primaryLight,
    ),
    washing: LabelStyle(
      label: 'قيد الغسيل',
      foreground: AppColors.info,
      background: AppColors.infoLight,
    ),
    ironing: LabelStyle(
      label: 'قيد الكي',
      foreground: AppColors.purple,
      background: AppColors.purpleLight,
    ),
    ready: LabelStyle(
      label: 'جاهز',
      foreground: AppColors.warning,
      background: AppColors.warningLight,
    ),
    delivered: LabelStyle(
      label: 'تم التسليم',
      foreground: AppColors.success,
      background: AppColors.successLight,
    ),
  };

  static final _arabicNames = {
    for (final MapEntry(key: name, value: style) in _styles.entries)
      ArabicText.normalize(style.label): name,
    ArabicText.normalize(_pickup): pending,
  };

  static String? apiName(String statusName) => _styles.containsKey(statusName)
      ? statusName
      : _arabicNames[ArabicText.normalize(statusName)];

  static LabelStyle style(String statusName) =>
      _styles[statusName] ??
      (_styles[apiName(statusName)] ?? _unknown).withLabel(statusName);
}
