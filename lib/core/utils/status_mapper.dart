import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/utils/arabic_text.dart';
import 'package:first_clean/core/utils/label_style.dart';

abstract final class StatusMapper {
  static const receiving = 'receiving';
  static const atLaundry = 'atLaundry';
  static const delivering = 'delivering';
  static const delivered = 'delivered';
  static const washing = 'washing';
  static const washed = 'washed';
  static const ironed = 'ironed';
  static const finished = 'finished';
  static const working = 'working';
  static const deliveredToCustomer = 'deliveredToCustomer';

  static const firstOrderStage = receiving;

  static const _unknown = LabelStyle(
    label: '',
    foreground: AppColors.textMuted,
    background: AppColors.greyLight,
  );

  static const _styles = {
    receiving: LabelStyle(
      label: 'جاري الاستلام',
      foreground: AppColors.textMuted,
      background: AppColors.greyLight,
    ),
    atLaundry: LabelStyle(
      label: 'تم الاستلام بواسطة المغسلة',
      foreground: AppColors.primary,
      background: AppColors.primaryLight,
    ),
    delivering: LabelStyle(
      label: 'جاري التسليم',
      foreground: AppColors.warning,
      background: AppColors.warningLight,
    ),
    delivered: LabelStyle(
      label: 'تم التسليم',
      foreground: AppColors.success,
      background: AppColors.successLight,
    ),
    washing: LabelStyle(
      label: 'قيد الغسيل',
      foreground: AppColors.info,
      background: AppColors.infoLight,
    ),
    washed: LabelStyle(
      label: 'تم الغسيل',
      foreground: AppColors.primary,
      background: AppColors.primaryLight,
    ),
    ironed: LabelStyle(
      label: 'تم الكي',
      foreground: AppColors.purple,
      background: AppColors.purpleLight,
    ),
    finished: LabelStyle(
      label: 'تم الانتهاء',
      foreground: AppColors.success,
      background: AppColors.successLight,
    ),
    working: LabelStyle(
      label: 'جاري العمل عليه',
      foreground: AppColors.info,
      background: AppColors.infoLight,
    ),
    deliveredToCustomer: LabelStyle(
      label: 'تم التسليم للعميل',
      foreground: AppColors.success,
      background: AppColors.successLight,
    ),
  };

  static final _arabicNames = {
    for (final MapEntry(key: name, value: style) in _styles.entries)
      ArabicText.normalize(style.label): name,
  };

  static String? apiName(String statusName) => _styles.containsKey(statusName)
      ? statusName
      : _arabicNames[ArabicText.normalize(statusName)];

  static LabelStyle style(String statusName) =>
      _styles[statusName] ??
      (_styles[apiName(statusName)]?.withLabel(statusName) ??
          _unknown.withLabel(statusName));
}
