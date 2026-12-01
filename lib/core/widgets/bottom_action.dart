import 'dart:math';

import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:flutter/widgets.dart';

class BottomAction extends StatelessWidget {
  const BottomAction({
    required this.action,
    required this.child,
    this.bottom = AppDimens.actionBottom,
    super.key,
  });

  final Widget action;
  final Widget child;
  final double bottom;

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.viewPaddingOf(context).bottom;
    return Column(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (_, constraints) => SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.screenPadding,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: child,
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppDimens.screenPadding,
            AppDimens.s8,
            AppDimens.screenPadding,
            max(bottom, inset + AppDimens.s12),
          ),
          child: action,
        ),
      ],
    );
  }
}
