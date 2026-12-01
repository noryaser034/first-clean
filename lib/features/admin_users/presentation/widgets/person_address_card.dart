import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/icon_tile.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/addresses/domain/entities/address.dart';
import 'package:first_clean/features/admin_users/presentation/admin_user_dimens.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/person_address_text.dart';
import 'package:flutter/widgets.dart';

class PersonAddressCard extends StatelessWidget {
  const PersonAddressCard({required this.address, super.key});

  final Address address;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.fromLTRB(
        AppDimens.cardPadding,
        AppDimens.s14,
        AppDimens.cardPadding,
        AdminUserDimens.addressBottom,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const IconTile(
            size: AdminUserDimens.addressTile,
            borderRadius: AppRadius.iconTileSmall,
            child: SvgIcon(AppAssets.location),
          ),
          const SizedBox(width: AppDimens.s12),
          Expanded(child: PersonAddressText(address: address)),
        ],
      ),
    );
  }
}
