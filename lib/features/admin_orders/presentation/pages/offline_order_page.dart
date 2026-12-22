import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/widgets/app_top_bar.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_items_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/offline_order_body.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/offline_order_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OfflineOrderPage extends StatelessWidget {
  const OfflineOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<OfflineOrderCubit>()),
        BlocProvider(create: (_) => getIt<OfflineItemsCubit>()..load()),
      ],
      child: const Scaffold(
        appBar: AppTopBar(title: AppStrings.offlineOrder),
        body: OfflineOrderListener(child: OfflineOrderBody()),
      ),
    );
  }
}
