import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/admin_users/domain/entities/person.dart';
import 'package:first_clean/features/admin_users/presentation/admin_user_strings.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/person_addresses.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/person_contact.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/person_identity.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/user_group_title.dart';
import 'package:flutter/widgets.dart';

class AdminUserContent extends StatelessWidget {
  const AdminUserContent({required this.person, super.key});

  final Person person;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppDimens.screenPadding,
        AppDimens.s8,
        AppDimens.screenPadding,
        AppDimens.s32,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PersonIdentity(person: person),
          const UserGroupTitle(title: AdminUserStrings.contact),
          PersonContact(person: person),
          UserGroupTitle(
            title: AdminUserStrings.addresses(person.addresses.length),
          ),
          PersonAddresses(addresses: person.addresses),
        ],
      ),
    );
  }
}
