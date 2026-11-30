import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/auth/presentation/widgets/country_code_box.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PhonePrefix extends StatelessWidget {
  const PhonePrefix({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      textDirection: TextDirection.ltr,
      mainAxisSize: MainAxisSize.min,
      children: [
        const CountryCodeBox(),
        const SizedBox(width: AppDimens.s10),
        SvgPicture.asset(
          AppAssets.phone,
          width: AppDimens.icon,
          height: AppDimens.icon,
        ),
      ],
    );
  }
}
