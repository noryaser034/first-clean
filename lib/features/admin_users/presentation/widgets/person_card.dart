import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/initial_avatar.dart';
import 'package:first_clean/core/widgets/role_badge.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/admin_users/domain/entities/person.dart';
import 'package:first_clean/features/admin_users/presentation/admin_user_dimens.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/person_card_text.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PersonCard extends StatelessWidget {
  const PersonCard({required this.person, super.key});

  final Person person;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => context.go(Routes.adminUser(person.personID)),
      padding: const EdgeInsetsDirectional.only(
        start: AdminUserDimens.cardStart,
        end: AdminUserDimens.cardEnd,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: AdminUserDimens.cardHeight,
        ),
        child: Row(
          children: [
            InitialAvatar(
              name: person.displayName,
              size: AdminUserDimens.avatar,
              style: AppTextStyles.price,
            ),
            const SizedBox(width: AppDimens.s10),
            Expanded(child: PersonCardText(person: person)),
            const SizedBox(width: AppDimens.s8),
            RoleBadge(roleName: person.role, isSmall: true),
            const SizedBox(width: AppDimens.s2),
            const SvgIcon(AppAssets.chevronEnd, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}
