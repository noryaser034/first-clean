import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:flutter/widgets.dart';

class CouponIcon extends StatelessWidget {
  const CouponIcon({required this.color, super.key});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: AppDimens.s6,
        end: AppDimens.s8,
      ),
      child: SvgIcon(AppAssets.ticket, color: color),
    );
  }
}
