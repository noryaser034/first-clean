import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_top_bar.dart';
import 'package:flutter/material.dart';

class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({required this.title, this.footer, super.key});

  final String title;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final footer = this.footer;
    return Scaffold(
      appBar: AppTopBar(title: title),
      body: Padding(
        padding: const EdgeInsets.all(AppDimens.screenPadding),
        child: Column(
          children: [
            Expanded(
              child: Center(child: Text(title, style: AppTextStyles.h1)),
            ),
            ?footer,
          ],
        ),
      ),
    );
  }
}
