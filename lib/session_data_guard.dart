import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_statuses_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/online_statuses_cubit.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_state.dart';
import 'package:first_clean/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:first_clean/features/orders/presentation/cubits/orders_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SessionDataGuard extends StatelessWidget {
  const SessionDataGuard({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<SessionCubit, SessionState>(
      listenWhen: (_, state) => state is SessionSignedOut,
      listener: (context, _) => _reset(context),
      child: child,
    );
  }

  void _reset(BuildContext context) {
    context.read<CartCubit>().clear();
    context.read<AddressesCubit>().reset();
    context.read<OrdersCubit>().reset();
    context.read<AdminOrdersCubit>().reset();
    context.read<OnlineStatusesCubit>().reset();
    context.read<OfflineStatusesCubit>().reset();
  }
}
