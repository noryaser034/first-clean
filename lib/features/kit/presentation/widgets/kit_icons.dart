import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/garment_icon.dart';
import 'package:first_clean/core/widgets/icon_tile.dart';
import 'package:first_clean/core/widgets/section_header.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/kit/presentation/kit_strings.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class KitIcons extends StatelessWidget {
  const KitIcons({super.key});

  @override
  Widget build(BuildContext context) {
    return KitSection(
      title: KitStrings.icons,
      children: [
        SectionHeader(
          title: KitStrings.garments.first,
          actionLabel: KitStrings.addItem,
          onAction: () {},
        ),
        Wrap(
          spacing: AppDimens.s8,
          runSpacing: AppDimens.s8,
          children: [
            for (final name in KitStrings.garments)
              IconTile(child: GarmentIcon(itemName: name)),
            const IconTile(child: SvgIcon(AppAssets.orders)),
            IconTile.small(icon: AppAssets.location),
            SvgPicture.asset(AppAssets.logo, width: AppDimens.iconTile),
            SvgPicture.asset(AppAssets.logoWhite, width: AppDimens.iconTile),
          ],
        ),
      ],
    );
  }
}
