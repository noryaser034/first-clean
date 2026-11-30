import 'package:first_clean/core/utils/status_mapper.dart';
import 'package:first_clean/core/widgets/status_option.dart';
import 'package:first_clean/core/widgets/status_select_box.dart';
import 'package:flutter/material.dart';

class StatusSelect extends StatelessWidget {
  const StatusSelect({
    required this.statusName,
    required this.options,
    required this.onSelected,
    this.isLarge = false,
    super.key,
  });

  final String statusName;
  final List<StatusOption> options;
  final ValueChanged<StatusOption>? onSelected;
  final bool isLarge;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<StatusOption>(
      enabled: onSelected != null,
      onSelected: onSelected,
      tooltip: StatusMapper.style(statusName).label,
      position: PopupMenuPosition.under,
      itemBuilder: (_) => [
        for (final option in options)
          PopupMenuItem(
            value: option,
            child: Text(StatusMapper.style(option.name).label),
          ),
      ],
      child: StatusSelectBox(
        style: StatusMapper.style(statusName),
        isLarge: isLarge,
      ),
    );
  }
}
