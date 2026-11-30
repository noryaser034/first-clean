import 'package:first_clean/core/widgets/admin_bottom_nav.dart';
import 'package:first_clean/core/widgets/app_top_bar.dart';
import 'package:first_clean/core/widgets/customer_bottom_nav.dart';
import 'package:first_clean/core/widgets/source_tag.dart';
import 'package:first_clean/features/kit/presentation/kit_strings.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_section.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_value.dart';
import 'package:flutter/material.dart';

class KitBars extends StatelessWidget {
  const KitBars({super.key});

  @override
  Widget build(BuildContext context) {
    return KitSection(
      title: KitStrings.bars,
      isFullWidth: true,
      children: [
        AppTopBar(
          title: KitStrings.order,
          onBack: () {},
          trailing: const SourceTag(isOnline: true),
        ),
        KitValue<int>(
          initial: 0,
          builder: (value, onChanged) =>
              CustomerBottomNav(currentIndex: value, onSelected: onChanged),
        ),
        KitValue<int>(
          initial: 0,
          builder: (value, onChanged) =>
              AdminBottomNav(currentIndex: value, onSelected: onChanged),
        ),
      ],
    );
  }
}
