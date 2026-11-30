import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/core/widgets/half_width_row.dart';
import 'package:first_clean/features/addresses/presentation/address_strings.dart';
import 'package:first_clean/features/addresses/presentation/address_validators.dart';
import 'package:flutter/material.dart';

class BuildingRow extends StatelessWidget {
  const BuildingRow({
    required this.building,
    required this.apartment,
    super.key,
  });

  final TextEditingController building;
  final TextEditingController apartment;

  @override
  Widget build(BuildContext context) {
    return HalfWidthRow(
      start: AppTextField(
        label: AddressStrings.buildingNumber,
        controller: building,
        textInputAction: TextInputAction.next,
        validator: AddressValidators.building,
      ),
      end: AppTextField(
        label: AddressStrings.apartmentNumber,
        controller: apartment,
        textInputAction: TextInputAction.next,
        validator: AddressValidators.apartment,
      ),
    );
  }
}
