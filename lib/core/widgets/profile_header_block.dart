import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/profile_identity.dart';
import 'package:flutter/material.dart';

class ProfileHeaderBlock extends StatelessWidget {
  const ProfileHeaderBlock({
    required this.title,
    required this.name,
    required this.email,
    this.badgeLabel,
    super.key,
  });

  final String title;
  final String name;
  final String email;
  final String? badgeLabel;

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    return Container(
      height: topInset + AppDimens.profileHeaderBody,
      padding: EdgeInsets.only(top: topInset),
      color: AppColors.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _title(),
          const SizedBox(height: AppDimens.s10),
          ProfileIdentity(name: name, email: email, badgeLabel: badgeLabel),
        ],
      ),
    );
  }

  Widget _title() => SizedBox(
    height: AppDimens.profileTitleHeight,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Text(
          title,
          style: AppTextStyles.h2.copyWith(color: AppColors.surface),
        ),
      ),
    ),
  );
}
