import 'package:first_clean/core/session/user_role.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/role_badge.dart';
import 'package:first_clean/core/widgets/source_tag.dart';
import 'package:first_clean/core/widgets/status_badge.dart';
import 'package:first_clean/features/kit/presentation/kit_statuses.dart';
import 'package:first_clean/features/kit/presentation/kit_strings.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_section.dart';
import 'package:flutter/material.dart';

class KitLabels extends StatelessWidget {
  const KitLabels({super.key});

  @override
  Widget build(BuildContext context) {
    return KitSection(
      title: KitStrings.labels,
      children: [
        _wrap([
          for (final option in KitStatuses.options)
            StatusBadge(statusName: option.name),
        ]),
        _wrap([
          for (final role in UserRole.values) RoleBadge(roleName: role.apiName),
        ]),
        _wrap(const [SourceTag(isOnline: true), SourceTag(isOnline: false)]),
      ],
    );
  }

  Widget _wrap(List<Widget> children) =>
      Wrap(spacing: AppDimens.s8, runSpacing: AppDimens.s8, children: children);
}
