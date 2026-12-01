import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/widgets/message_state.dart';
import 'package:first_clean/core/widgets/outline_button.dart';
import 'package:flutter/material.dart';

class ErrorState extends StatelessWidget {
  const ErrorState({required this.message, this.onRetry, super.key});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return MessageState(
      icon: AppAssets.error,
      title: AppStrings.errorTitle,
      message: message,
      action: onRetry == null
          ? null
          : OutlineButton(
              label: AppStrings.retry,
              isDense: true,
              onPressed: onRetry,
            ),
    );
  }
}
