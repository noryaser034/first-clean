import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/item_action_cubit.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/item_action_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemActionScope extends StatelessWidget {
  const ItemActionScope({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ItemActionCubit>(),
      child: BlocListener<ItemActionCubit, ItemActionState>(
        listenWhen: (_, state) => state is ItemActionDone,
        listener: (context, _) => Navigator.of(context).pop(true),
        child: child,
      ),
    );
  }
}
