import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_chip.dart';
import 'package:first_clean/features/admin_users/presentation/admin_user_strings.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/person_group.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/persons_filter_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GroupChips extends StatelessWidget {
  const GroupChips({super.key});

  static const _labels = {
    PersonGroup.all: AdminUserStrings.all,
    PersonGroup.customers: AdminUserStrings.customers,
    PersonGroup.admins: AdminUserStrings.admins,
  };

  @override
  Widget build(BuildContext context) {
    final filter = context.watch<PersonsFilterCubit>();
    return Wrap(
      spacing: AppDimens.s8,
      runSpacing: AppDimens.s8,
      children: [
        for (final MapEntry(key: group, value: label) in _labels.entries)
          AppChip(
            label: label,
            isSelected: filter.state.group == group,
            onTap: () => filter.selectGroup(group),
          ),
      ],
    );
  }
}
