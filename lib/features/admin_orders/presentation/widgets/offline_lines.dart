import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/offline_line_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OfflineLines extends StatelessWidget {
  const OfflineLines({super.key});

  @override
  Widget build(BuildContext context) {
    final lines = context.select((OfflineOrderCubit cubit) {
      return cubit.state.lines;
    });
    return Column(
      spacing: AppDimens.s8,
      children: [
        for (final line in lines)
          OfflineLineCard(key: ValueKey(line.itemServiceID), line: line),
      ],
    );
  }
}
