import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/addresses/presentation/address_dimens.dart';
import 'package:flutter/widgets.dart';

class AddressHero extends StatelessWidget {
  const AddressHero({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AddressDimens.heroHeight,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: AppRadius.addressHero,
      ),
      child: const SvgIcon(AppAssets.location, size: AddressDimens.heroIcon),
    );
  }
}
