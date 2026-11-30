import 'package:first_clean/core/widgets/logout_button.dart';
import 'package:first_clean/core/widgets/outline_button.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/kit/presentation/kit_strings.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_section.dart';
import 'package:flutter/material.dart';

class KitButtons extends StatelessWidget {
  const KitButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return KitSection(
      title: KitStrings.buttons,
      children: [
        PrimaryButton(label: KitStrings.confirmOrder, onPressed: () {}),
        PrimaryButton(
          label: KitStrings.confirmOrder,
          isDense: true,
          isLoading: true,
          onPressed: () {},
        ),
        const PrimaryButton(label: KitStrings.confirmOrder, onPressed: null),
        OutlineButton(label: KitStrings.backHome, onPressed: () {}),
        LogoutButton(onPressed: () {}),
      ],
    );
  }
}
