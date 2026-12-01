import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/features/admin_users/domain/entities/person.dart';
import 'package:first_clean/features/admin_users/presentation/admin_user_strings.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/contact_row.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/user_note.dart';
import 'package:flutter/material.dart';

class PersonContact extends StatelessWidget {
  const PersonContact({required this.person, super.key});

  final Person person;

  @override
  Widget build(BuildContext context) {
    final rows = [
      if (person.publicEmail.isNotEmpty)
        ContactRow(icon: AppAssets.mail, text: person.publicEmail),
      if (person.phone.isNotEmpty)
        ContactRow(icon: AppAssets.phone, text: person.phone),
    ];
    if (rows.isEmpty) return const UserNote(AdminUserStrings.noContact);
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          for (final (index, row) in rows.indexed) ...[
            if (index > 0)
              const Divider(
                height: 0,
                indent: AppDimens.cardPadding,
                endIndent: AppDimens.cardPadding,
              ),
            row,
          ],
        ],
      ),
    );
  }
}
