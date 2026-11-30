import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GarmentIcon extends StatelessWidget {
  const GarmentIcon({
    required this.itemName,
    this.size = AppDimens.iconLarge,
    super.key,
  });

  final String itemName;
  final double size;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    AppAssets.garment(itemName),
    width: size,
    height: size,
    excludeFromSemantics: true,
  );
}
