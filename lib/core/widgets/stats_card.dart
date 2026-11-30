import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/stat_cell.dart';
import 'package:first_clean/core/widgets/stat_entry.dart';
import 'package:flutter/material.dart';

class StatsCard extends StatelessWidget {
  const StatsCard({required this.entries, super.key});

  final List<StatEntry> entries;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      child: SizedBox(
        height: AppDimens.statsCardHeight,
        child: Row(
          children: [
            for (final (index, entry) in entries.indexed) ...[
              if (index > 0)
                const SizedBox(
                  height: AppDimens.statsDividerHeight,
                  child: VerticalDivider(),
                ),
              Expanded(child: StatCell(entry: entry)),
            ],
          ],
        ),
      ),
    );
  }
}
