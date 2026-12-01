import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/addresses/domain/entities/address.dart';
import 'package:first_clean/features/addresses/presentation/address_strings.dart';
import 'package:first_clean/features/admin_users/presentation/admin_user_dimens.dart';
import 'package:first_clean/features/admin_users/presentation/admin_user_strings.dart';
import 'package:flutter/widgets.dart';

class PersonAddressText extends StatelessWidget {
  const PersonAddressText({required this.address, super.key});

  final Address address;

  @override
  Widget build(BuildContext context) {
    final contact = AdminUserStrings.addressContact(address);
    return Padding(
      padding: const EdgeInsets.only(top: AdminUserDimens.addressTextTop),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppDimens.s2,
        children: [
          Text(
            AddressStrings.title(address),
            style: AppTextStyles.bodySmallStrong,
          ),
          Text(AddressStrings.building(address), style: AppTextStyles.caption),
          if (contact.isNotEmpty) Text(contact, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}
