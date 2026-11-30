import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/section_header.dart';
import 'package:flutter/material.dart';

class KitSection extends StatelessWidget {
  const KitSection({
    required this.title,
    required this.children,
    this.isFullWidth = false,
    super.key,
  });

  final String title;
  final List<Widget> children;
  final bool isFullWidth;

  @override
  Widget build(BuildContext context) {
    const padding = EdgeInsets.symmetric(horizontal: AppDimens.screenPadding);
    return Padding(
      padding: const EdgeInsets.only(top: AppDimens.s24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: padding,
            child: SectionHeader(title: title, isLarge: true),
          ),
          const SizedBox(height: AppDimens.sectionGap),
          for (final child in children)
            Padding(
              padding: (isFullWidth ? EdgeInsets.zero : padding).copyWith(
                bottom: AppDimens.s12,
              ),
              child: child,
            ),
        ],
      ),
    );
  }
}
