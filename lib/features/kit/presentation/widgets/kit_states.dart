import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/widgets/empty_state.dart';
import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/features/kit/presentation/kit_strings.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_section.dart';
import 'package:flutter/material.dart';

class KitStates extends StatelessWidget {
  const KitStates({super.key});

  @override
  Widget build(BuildContext context) {
    return KitSection(
      title: KitStrings.states,
      children: [
        const LoadingState(),
        const EmptyState(
          icon: AppAssets.orders,
          title: KitStrings.emptyTitle,
          message: KitStrings.emptyMessage,
        ),
        ErrorState(message: AppStrings.networkError, onRetry: () {}),
      ],
    );
  }
}
