import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:flutter/widgets.dart';

class SheetHandle extends StatelessWidget {
  const SheetHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppDimens.sheetHandleTop),
      child: Center(
        child: Container(
          width: AppDimens.sheetHandleWidth,
          height: AppDimens.sheetHandleHeight,
          decoration: const BoxDecoration(
            color: AppColors.radioOff,
            borderRadius: AppRadius.badge,
          ),
        ),
      ),
    );
  }
}
