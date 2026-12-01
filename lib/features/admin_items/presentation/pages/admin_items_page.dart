import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/admin_items_cubit.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/admin_items_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminItemsPage extends StatelessWidget {
  const AdminItemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AdminItemsCubit>()..load(),
      child: const Scaffold(
        body: SafeArea(bottom: false, child: AdminItemsBody()),
      ),
    );
  }
}
