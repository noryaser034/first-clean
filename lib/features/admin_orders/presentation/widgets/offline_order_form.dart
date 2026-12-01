import 'package:first_clean/core/widgets/app_snack_bar.dart';
import 'package:first_clean/core/widgets/bottom_action.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_controllers.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/create_offline_button.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/offline_order_content.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OfflineOrderForm extends StatefulWidget {
  const OfflineOrderForm({required this.items, super.key});

  final List<Item> items;

  @override
  State<OfflineOrderForm> createState() => _OfflineOrderFormState();
}

class _OfflineOrderFormState extends State<OfflineOrderForm> {
  final _formKey = GlobalKey<FormState>();
  final _controllers = OfflineOrderControllers();

  @override
  void dispose() {
    _controllers.dispose();
    super.dispose();
  }

  void _submit() {
    final order = context.read<OfflineOrderCubit>();
    if (!_formKey.currentState!.validate()) return;
    if (order.state.lines.isEmpty) {
      return AppSnackBar.error(context, OfflineOrderStrings.requiredLines);
    }
    FocusScope.of(context).unfocus();
    order.create(
      fullName: _controllers.fullName.text.trim(),
      phoneNumber: _controllers.phoneNumber,
      address: _controllers.address.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomAction(
      bottom: AdminOrderDimens.actionBottom,
      action: CreateOfflineButton(onPressed: _submit),
      child: Form(
        autovalidateMode: AutovalidateMode.onUserInteractionIfError,
        key: _formKey,
        child: OfflineOrderContent(
          controllers: _controllers,
          items: widget.items,
        ),
      ),
    );
  }
}
