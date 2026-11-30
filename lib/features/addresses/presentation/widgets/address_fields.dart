import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/features/addresses/presentation/address_controllers.dart';
import 'package:first_clean/features/addresses/presentation/address_dimens.dart';
import 'package:first_clean/features/addresses/presentation/address_strings.dart';
import 'package:first_clean/features/addresses/presentation/address_validators.dart';
import 'package:first_clean/features/addresses/presentation/widgets/address_phone_field.dart';
import 'package:first_clean/features/addresses/presentation/widgets/building_row.dart';
import 'package:flutter/material.dart';

class AddressFields extends StatelessWidget {
  const AddressFields({required this.controllers, super.key});

  final AddressControllers controllers;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AddressDimens.fieldGap,
      children: [
        AppTextField(
          label: AddressStrings.area,
          controller: controllers.area,
          textInputAction: TextInputAction.next,
          validator: AddressValidators.area,
        ),
        AppTextField(
          label: AddressStrings.street,
          controller: controllers.street,
          textInputAction: TextInputAction.next,
          validator: AddressValidators.street,
        ),
        BuildingRow(
          building: controllers.building,
          apartment: controllers.apartment,
        ),
        AddressPhoneField(controller: controllers.phone),
        AppTextField(
          label: AddressStrings.landmark,
          controller: controllers.landmark,
          textInputAction: TextInputAction.done,
        ),
      ],
    );
  }
}
