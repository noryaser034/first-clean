import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/number_input.dart';
import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/core/widgets/sheet_frame.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_validators.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_price_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_price_state.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/item_price_error.dart';
import 'package:first_clean/features/orders/domain/entities/order_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemPriceSheet extends StatefulWidget {
  const ItemPriceSheet({required this.item, super.key});

  final OrderItem item;

  static Future<bool?> show(
    BuildContext context, {
    required int orderId,
    required OrderItem item,
  }) => showModalBottomSheet<bool>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.background,
    shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheet),
    builder: (_) => BlocProvider(
      create: (_) =>
          getIt<ItemPriceCubit>(param1: orderId, param2: item.orderItemID),
      child: ItemPriceSheet(item: item),
    ),
  );

  @override
  State<ItemPriceSheet> createState() => _ItemPriceSheetState();
}

class _ItemPriceSheetState extends State<ItemPriceSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _price = TextEditingController(
    text: widget.item.subTotal > 0 ? '${widget.item.subTotal}' : '',
  );

  @override
  void dispose() {
    _price.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<ItemPriceCubit>().save(NumberInput.toDecimal(_price.text)!);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ItemPriceCubit, ItemPriceState>(
      listenWhen: (_, state) => state is ItemPriceSaved,
      listener: (context, _) => Navigator.of(context).pop(true),
      child: SheetFrame(
        title: AdminOrderStrings.priceTitle,
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteractionIfError,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: AdminOrderStrings.priceLabel,
                controller: _price,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: TextInputAction.done,
                validator: AdminOrderValidators.price,
              ),
              Text(AdminOrderStrings.priceNote, style: AppTextStyles.caption),
              const ItemPriceError(),
              const SizedBox(height: AppDimens.s20),
              PrimaryButton(
                label: AdminOrderStrings.savePrice,
                isLoading: context.select(
                  (ItemPriceCubit cubit) => cubit.state.isBusy,
                ),
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
