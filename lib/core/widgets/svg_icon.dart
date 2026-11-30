import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgIcon extends StatelessWidget {
  const SvgIcon(this.asset, {super.key});

  final String asset;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    asset,
    width: AppDimens.icon,
    height: AppDimens.icon,
    excludeFromSemantics: true,
  );
}
