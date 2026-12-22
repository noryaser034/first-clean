import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/utils/status_mapper.dart';
import 'package:first_clean/core/widgets/sheet_frame.dart';
import 'package:first_clean/core/widgets/sheet_handle.dart';
import 'package:first_clean/core/widgets/status_option.dart';
import 'package:first_clean/core/widgets/status_picker_option.dart';
import 'package:flutter/material.dart';

class StatusPickerSheet extends StatelessWidget {
  const StatusPickerSheet({
    required this.options,
    required this.currentName,
    super.key,
  });

  final List<StatusOption> options;
  final String currentName;

  static Future<StatusOption?> show(
    BuildContext context, {
    required List<StatusOption> options,
    required String currentName,
  }) => showModalBottomSheet<StatusOption>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheet),
    builder: (_) =>
        StatusPickerSheet(options: options, currentName: currentName),
  );

  @override
  Widget build(BuildContext context) {
    final current = StatusMapper.style(currentName).label;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SheetHandle(),
        Flexible(
          child: SheetFrame(
            title: AppStrings.chooseStatus,
            child: Column(
              spacing: AppDimens.s8,
              children: [
                for (final option in options)
                  StatusPickerOption(
                    option: option,
                    isCurrent: StatusMapper.style(option.name).label == current,
                    onTap: () => Navigator.of(context).pop(option),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
