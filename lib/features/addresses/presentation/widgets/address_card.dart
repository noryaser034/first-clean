import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/radio_mark.dart';
import 'package:first_clean/core/widgets/title_subtitle.dart';
import 'package:first_clean/features/addresses/domain/entities/address.dart';
import 'package:first_clean/features/addresses/presentation/address_dimens.dart';
import 'package:first_clean/features/addresses/presentation/address_strings.dart';
import 'package:flutter/widgets.dart';

class AddressCard extends StatelessWidget {
  const AddressCard({
    required this.address,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final Address address;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      isSelected: isSelected,
      onTap: onTap,
      borderRadius: AppRadius.addressCard,
      selectedBorderWidth: AddressDimens.cardSelectedBorder,
      padding: const EdgeInsetsDirectional.fromSTEB(
        AddressDimens.cardStart,
        AddressDimens.cardVerticalPadding,
        AppDimens.s14,
        AddressDimens.cardVerticalPadding,
      ),
      child: Row(
        children: [
          RadioMark(isSelected: isSelected),
          const SizedBox(width: AppDimens.radioCardGap),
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
    );
  }
}
