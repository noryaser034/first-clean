import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_search_field.dart';
import 'package:first_clean/core/widgets/page_heading.dart';
import 'package:first_clean/features/admin_users/presentation/admin_user_dimens.dart';
import 'package:first_clean/features/admin_users/presentation/admin_user_strings.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/persons_filter_cubit.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/group_chips.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminUsersTop extends StatelessWidget {
  const AdminUsersTop({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageHeading(
          title: AppStrings.users,
          subtitle: AdminUserStrings.subtitle,
          isLarge: true,
        ),
        AppSearchField(
          hint: AdminUserStrings.searchHint,
          onChanged: context.read<PersonsFilterCubit>().search,
        ),
        const SizedBox(height: AdminUserDimens.searchGap),
        const GroupChips(),
        const SizedBox(height: AppDimens.s14),
      ],
    );
  }
}
