import 'package:first_clean/core/session/user_role.dart';
import 'package:first_clean/core/utils/role_mapper.dart';
import 'package:first_clean/core/widgets/label_badge.dart';
import 'package:flutter/material.dart';

class RoleBadge extends StatelessWidget {
  const RoleBadge({required this.role, super.key});

  final UserRole role;

  @override
  Widget build(BuildContext context) =>
      LabelBadge(style: RoleMapper.style(role));
}
