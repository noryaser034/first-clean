import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/icon_tile.dart';
import 'package:first_clean/core/widgets/title_subtitle.dart';
import 'package:first_clean/features/addresses/domain/entities/address.dart';
import 'package:first_clean/features/addresses/presentation/address_strings.dart';
import 'package:first_clean/features/profile/presentation/profile_dimens.dart';
import 'package:flutter/material.dart';

class SavedAddressCard extends StatelessWidget {
  const SavedAddressCard({required this.address, super.key});

  final Address address;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      borderRadius: AppRadius.addressCard,
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.s14),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: ProfileDimens.addressCardHeight,
        ),
        child: Row(
          children: [
            IconTile.small(icon: AppAssets.location),
            const SizedBox(width: AppDimens.s12),
            Expanded(
              child: TitleSubtitle(
                title: AddressStrings.title(address),
                subtitle: AddressStrings.details(address),
                titleStyle: AppTextStyles.bodySmallStrong,
                spacing: AppDimens.s2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
