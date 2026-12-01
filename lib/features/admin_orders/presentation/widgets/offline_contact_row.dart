import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/core/widgets/half_width_row.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_controllers.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_validators.dart';
import 'package:flutter/material.dart';

class OfflineContactRow extends StatelessWidget {
  const OfflineContactRow({required this.controllers, super.key});

  final OfflineOrderControllers controllers;

  @override
  Widget build(BuildContext context) {
    return HalfWidthRow(
      start: AppTextField(
        label: OfflineOrderStrings.phone,
        controller: controllers.phone,
        isLatin: true,
        keyboardType: TextInputType.phone,
        textInputAction: TextInputAction.next,
        validator: OfflineOrderValidators.phone,
      ),
      end: AppTextField(
        label: OfflineOrderStrings.address,
        controller: controllers.address,
        textInputAction: TextInputAction.done,
      ),
    );
  }
}
