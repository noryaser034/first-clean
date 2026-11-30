import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PasswordLockIcon extends StatelessWidget {
  const PasswordLockIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: AppDimens.s14),
      child: SvgPicture.asset(
        AppAssets.lock,
        width: AppDimens.icon,
        height: AppDimens.icon,
      ),
    );
  }
}
