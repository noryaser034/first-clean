import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/initial_avatar.dart';
import 'package:first_clean/core/widgets/role_badge.dart';
import 'package:first_clean/features/admin_users/domain/entities/person.dart';
import 'package:first_clean/features/admin_users/presentation/admin_user_dimens.dart';
import 'package:first_clean/features/admin_users/presentation/admin_user_strings.dart';
import 'package:flutter/widgets.dart';

class PersonIdentity extends StatelessWidget {
  const PersonIdentity({required this.person, super.key});

  final Person person;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.fromLTRB(
        AppDimens.cardPadding,
        AdminUserDimens.identityTop,
        AppDimens.cardPadding,
        AdminUserDimens.identityBottom,
      ),
      child: Column(
        children: [
          InitialAvatar(
            name: person.displayName,
            size: AdminUserDimens.avatarLarge,
            style: AppTextStyles.h1Large,
          ),
          const SizedBox(height: AdminUserDimens.nameGap),
          Text(
            person.displayName,
            textAlign: TextAlign.center,
            style: AppTextStyles.h3,
          ),
          const SizedBox(height: AppDimens.s4),
          RoleBadge(
            roleName: person.role,
            horizontalPadding: AdminUserDimens.badgePadding,
          ),
          const SizedBox(height: AdminUserDimens.accountGap),
          Text(
            AdminUserStrings.account(person.personID),
            style: AppTextStyles.caption,
          ),
        ],
      ),
    );
  }
}
