import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/role_mapper.dart';
import 'package:first_clean/core/widgets/label_badge.dart';
import 'package:flutter/widgets.dart';

class RoleBadge extends StatelessWidget {
  const RoleBadge({
    required this.roleName,
    this.isSmall = false,
    this.horizontalPadding = AppDimens.s12,
    super.key,
  });

  final String roleName;
  final bool isSmall;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return LabelBadge(
      style: RoleMapper.styleOf(roleName),
      horizontalPadding: horizontalPadding,
      textStyle: isSmall ? AppTextStyles.tinyStrong : null,
    );
  }
}
