import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_back_button.dart';
import 'package:flutter/material.dart';

class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTopBar({required this.title, this.onBack, this.trailing, super.key});

  final String title;
  final VoidCallback? onBack;
  final Widget? trailing;

  @override
  Size get preferredSize => const Size.fromHeight(AppDimens.appBarHeight);

  @override
  Widget build(BuildContext context) {
    final showBack = onBack != null || Navigator.of(context).canPop();
    final trailing = this.trailing;
    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: AppDimens.appBarHeight,
      leadingWidth: AppDimens.appBarLeadingWidth,
      leading: showBack ? AppBackButton(onBack: onBack) : null,
      titleSpacing: showBack ? 0 : AppDimens.screenPadding,
      title: Text(title),
      actionsPadding: const EdgeInsetsDirectional.only(
        end: AppDimens.screenPadding,
      ),
      actions: [if (trailing != null) Center(child: trailing)],
    );
  }
}
