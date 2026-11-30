import 'package:first_clean/core/config/app_assets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({required this.size, super.key}) : _asset = AppAssets.logo;

  const AppLogo.white({required this.size, super.key})
    : _asset = AppAssets.logoWhite;

  final double size;
  final String _asset;

  @override
  Widget build(BuildContext context) =>
      SvgPicture.asset(_asset, width: size, height: size);
}
