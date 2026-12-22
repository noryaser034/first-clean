import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_chip.dart';
import 'package:flutter/widgets.dart';

class StatusChipsFailed extends StatelessWidget {
  const StatusChipsFailed({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: AppChip(
          label: AppStrings.retry,
          isSelected: false,
          onTap: onRetry,
        ),
      ),
    );
  }
}
