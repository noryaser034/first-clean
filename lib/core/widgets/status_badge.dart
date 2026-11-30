import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/utils/status_mapper.dart';
import 'package:first_clean/core/widgets/label_badge.dart';
import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({required this.statusName, super.key});

  final String statusName;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: AppDimens.statusBadgeMaxWidth,
      ),
      child: LabelBadge(style: StatusMapper.style(statusName)),
    );
  }
}
