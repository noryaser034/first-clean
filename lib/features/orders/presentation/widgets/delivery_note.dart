import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/orders/presentation/cubits/order_details_state.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:first_clean/features/orders/presentation/widgets/delivery_note_box.dart';
import 'package:flutter/widgets.dart';

class DeliveryNote extends StatelessWidget {
  const DeliveryNote({required this.state, super.key});

  final OrderDetailsState state;

  @override
  Widget build(BuildContext context) {
    final note = switch (state) {
      OrderDetailsLoading() => const SizedBox(
        height: OrderDimens.deliveryNoteHeight,
      ),
      OrderDetailsLoaded(:final details) => switch (details.nearestDelivery) {
        final date? => DeliveryNoteBox(date: date),
        null => null,
      },
      OrderDetailsFailed() => null,
    };
    if (note == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.s16),
      child: note,
    );
  }
}
