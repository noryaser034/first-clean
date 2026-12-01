import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/days_formatter.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/add_line_button.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServicePickerFooter extends StatelessWidget {
  const ServicePickerFooter({
    required this.item,
    required this.service,
    super.key,
  });

  final Item item;
  final ItemService service;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            OfflineOrderStrings.price(
              MoneyFormatter.format(service.price),
              DaysFormatter.format(service.durationDays),
            ),
            style: AppTextStyles.captionStrong.copyWith(
              color: AppColors.primary,
            ),
          ),
        ),
        AddLineButton(
          onPressed: () => context.read<OfflineOrderCubit>().add(item, service),
        ),
      ],
    );
  }
}
