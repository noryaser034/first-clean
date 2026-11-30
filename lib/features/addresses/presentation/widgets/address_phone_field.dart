import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/utils/validators.dart';
import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/addresses/presentation/address_strings.dart';
import 'package:flutter/material.dart';

class AddressPhoneField extends StatelessWidget {
  const AddressPhoneField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: AddressStrings.phone,
      controller: controller,
      isLatin: true,
      keyboardType: TextInputType.phone,
      textInputAction: TextInputAction.next,
      validator: Validators.phone,
      trailing: const Center(widthFactor: 1, child: SvgIcon(AppAssets.phone)),
    );
  }
}
