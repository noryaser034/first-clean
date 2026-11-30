import 'package:first_clean/core/config/app_assets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({required this.size, super.key});

  final double size;

  @override
  Widget build(BuildContext context) =>
      SvgPicture.asset(AppAssets.logo, width: size, height: size);
}
