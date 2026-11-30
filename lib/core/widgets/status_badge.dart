import 'package:first_clean/core/utils/status_mapper.dart';
import 'package:first_clean/core/widgets/label_badge.dart';
import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({required this.statusName, super.key});

  final String statusName;

  @override
  Widget build(BuildContext context) =>
      LabelBadge(style: StatusMapper.style(statusName));
}
