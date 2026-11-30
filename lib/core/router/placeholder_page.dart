import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_top_bar.dart';
import 'package:flutter/material.dart';

class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar(title: title),
      body: Center(child: Text(title, style: AppTextStyles.h1)),
    );
  }
}
