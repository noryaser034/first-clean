import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:flutter/widgets.dart';

class TagError extends StatelessWidget {
  const TagError({required this.failure, super.key});

  final Failure? failure;

  @override
  Widget build(BuildContext context) {
    final failure = this.failure;
    if (failure == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AppDimens.s12),
      child: Text(
        failure.message,
        style: AppTextStyles.labelStrong.copyWith(color: AppColors.danger),
      ),
    );
  }
}
