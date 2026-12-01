import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/core/widgets/section_header.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_controllers.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_validators.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/offline_contact_row.dart';
import 'package:flutter/material.dart';

class OfflineCustomerFields extends StatelessWidget {
  const OfflineCustomerFields({required this.controllers, super.key});

  final OfflineOrderControllers controllers;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader(title: OfflineOrderStrings.customer),
        const SizedBox(height: AdminOrderDimens.formTitleGap),
        AppTextField(
          label: OfflineOrderStrings.fullName,
          controller: controllers.fullName,
          textInputAction: TextInputAction.next,
          validator: OfflineOrderValidators.fullName,
        ),
        OfflineContactRow(controllers: controllers),
      ],
    );
  }
}
