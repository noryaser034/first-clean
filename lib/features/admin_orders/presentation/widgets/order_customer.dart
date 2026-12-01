import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_details.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/customer_card.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/online_customer.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/person_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderCustomer extends StatelessWidget {
  const OrderCustomer({required this.details, super.key});

  final AdminOrderDetails details;

  @override
  Widget build(BuildContext context) {
    final personId = details.personID;
    if (personId == null) {
      return CustomerCard(
        name: AdminOrderStrings.offlineCustomer(details.customerID),
      );
    }
    return BlocProvider(
      key: ValueKey(personId),
      create: (_) => getIt<PersonCubit>(param1: personId)..load(),
      child: const OnlineCustomer(),
    );
  }
}
