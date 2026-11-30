import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/features/catalog/presentation/cubits/catalog_cubit.dart';
import 'package:first_clean/features/catalog/presentation/cubits/catalog_state.dart';
import 'package:first_clean/features/catalog/presentation/widgets/items_result.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeItems extends StatelessWidget {
  const HomeItems({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CatalogCubit, CatalogState>(
      builder: (context, state) => switch (state) {
        CatalogLoading() => const SliverToBoxAdapter(child: LoadingState()),
        CatalogFailed(:final failure) => SliverToBoxAdapter(
          child: ErrorState(
            message: failure.message,
            onRetry: context.read<CatalogCubit>().load,
          ),
        ),
        CatalogLoaded(:final items) => ItemsResult(items: items),
      },
    );
  }
}
