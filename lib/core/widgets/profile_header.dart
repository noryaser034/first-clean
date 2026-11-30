import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/profile_header_block.dart';
import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    required this.title,
    required this.name,
    required this.phone,
    required this.stats,
    this.badgeLabel,
    super.key,
  });

  final String title;
  final String name;
  final String phone;
  final Widget stats;
  final String? badgeLabel;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ProfileHeaderBlock(
          title: title,
          name: name,
          phone: phone,
          badgeLabel: badgeLabel,
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppDimens.screenPadding,
            _statsTop(context),
            AppDimens.screenPadding,
            0,
          ),
          child: stats,
        ),
      ],
    );
  }

  double _statsTop(BuildContext context) =>
      MediaQuery.paddingOf(context).top +
      AppDimens.profileHeaderBody -
      AppDimens.statsCardOverlap;
}
