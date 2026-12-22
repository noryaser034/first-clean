import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_chip.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_tag.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_tag_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TagChoices extends StatelessWidget {
  const TagChoices({required this.tags, required this.selectedId, super.key});

  final List<OrderTag> tags;
  final int? selectedId;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ItemTagCubit>();
    return Wrap(
      spacing: AppDimens.s8,
      runSpacing: AppDimens.s8,
      children: [
        for (final tag in tags)
          AppChip(
            label: tag.tagCode,
            isSelected: tag.tagID == selectedId,
            onTap: () => cubit.select(tag.tagID),
          ),
      ],
    );
  }
}
