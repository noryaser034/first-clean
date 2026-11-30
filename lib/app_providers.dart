import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart';
import 'package:first_clean/features/addresses/presentation/widgets/addresses_session_guard.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart';
import 'package:first_clean/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:first_clean/features/cart/presentation/widgets/cart_session_guard.dart';
import 'package:first_clean/features/catalog/presentation/cubits/catalog_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppProviders extends StatelessWidget {
  const AppProviders({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<SessionCubit>()),
        BlocProvider(create: (_) => getIt<CatalogCubit>()..load()),
        BlocProvider(create: (_) => getIt<CartCubit>()),
        BlocProvider(create: (_) => getIt<AddressesCubit>()),
      ],
      child: CartSessionGuard(child: AddressesSessionGuard(child: child)),
    );
  }
}
