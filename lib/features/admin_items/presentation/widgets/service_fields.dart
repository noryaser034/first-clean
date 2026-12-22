import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_checkbox_field.dart';
import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_validators.dart';
import 'package:first_clean/features/admin_items/presentation/service_controllers.dart';
import 'package:flutter/material.dart';

class ServiceFields extends StatelessWidget {
  const ServiceFields({
    required this.controllers,
    required this.hasName,
    super.key,
  });

  final ServiceControllers controllers;
  final bool hasName;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppDimens.s4,
      children: [
        if (hasName)
          AppTextField(
            label: AdminItemStrings.serviceName,
            controller: controllers.name,
            textInputAction: TextInputAction.next,
            validator: AdminItemValidators.name,
          ),
        AppTextField(
          label: AdminItemStrings.price,
          controller: controllers.price,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          validator: controllers.validatePrice,
        ),
        AppTextField(
          label: AdminItemStrings.days,
          controller: controllers.days,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          validator: AdminItemValidators.days,
        ),
        AppCheckboxField(
          label: AdminItemStrings.dynamicPrice,
          initialValue: controllers.isDynamicPrice,
          onChanged: (value) => controllers.isDynamicPrice = value,
        ),
      ],
    );
  }
}
