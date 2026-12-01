import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/widgets/empty_state.dart';
import 'package:first_clean/features/admin_users/presentation/admin_user_strings.dart';
import 'package:flutter/material.dart';

class PersonsEmpty extends StatelessWidget {
  const PersonsEmpty({required this.hasPersons, super.key});

  final bool hasPersons;

  @override
  Widget build(BuildContext context) => EmptyState(
    icon: AppAssets.users,
    title: hasPersons
        ? AdminUserStrings.noMatchTitle
        : AdminUserStrings.emptyTitle,
    message: hasPersons
        ? AdminUserStrings.noMatchMessage
        : AdminUserStrings.emptyMessage,
  );
}
