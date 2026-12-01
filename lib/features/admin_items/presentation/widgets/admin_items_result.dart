import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/widgets/empty_state.dart';
import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/admin_items_cubit.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/admin_items_state.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/managed_items.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminItemsResult extends StatelessWidget {
  const AdminItemsResult({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminItemsCubit, AdminItemsState>(
      builder: (context, state) => switch (state) {
        AdminItemsLoading() => const SliverToBoxAdapter(child: LoadingState()),
        AdminItemsFailed(:final failure) => SliverToBoxAdapter(
          child: ErrorState(
            message: failure.message,
            onRetry: context.read<AdminItemsCubit>().load,
          ),
        ),
        AdminItemsLoaded(:final items) when items.isEmpty =>
          const SliverToBoxAdapter(
            child: EmptyState(
              icon: AppAssets.shirt,
              title: AdminItemStrings.emptyTitle,
              message: AdminItemStrings.emptyMessage,
            ),
          ),
        final AdminItemsLoaded loaded => ManagedItems(state: loaded),
      },
    );
  }
}
