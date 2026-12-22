import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_tag_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_tag_state.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/item_tag_ready_view.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemTagBody extends StatelessWidget {
  const ItemTagBody({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ItemTagCubit>().state;
    return switch (state) {
      ItemTagFailed(:final failure) => ErrorState(
        message: failure.message,
        onRetry: context.read<ItemTagCubit>().load,
      ),
      final ItemTagReady ready => ItemTagReadyView(state: ready),
      _ => const LoadingState(),
    };
  }
}
