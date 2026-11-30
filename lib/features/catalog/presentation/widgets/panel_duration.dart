import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/days_formatter.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/catalog/presentation/catalog_strings.dart';
import 'package:flutter/widgets.dart';

class PanelDuration extends StatelessWidget {
  const PanelDuration({required this.days, super.key});

  final int days;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SvgIcon(AppAssets.clock),
        const SizedBox(width: AppDimens.s6),
        Expanded(
          child: Text(
            CatalogStrings.readyWithin(DaysFormatter.format(days)),
            style: AppTextStyles.bodyMeta.copyWith(color: AppColors.textMuted),
          ),
        ),
      ],
    );
  }
}
