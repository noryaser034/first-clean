import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:first_clean/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:first_clean/features/cart/presentation/widgets/cart_line_card.dart';
import 'package:first_clean/features/cart/presentation/widgets/remove_line_background.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DismissibleCartLine extends StatelessWidget {
  const DismissibleCartLine({required this.line, super.key});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(line.itemServiceID),
      background: const RemoveLineBackground(
        alignment: AlignmentDirectional.centerStart,
      ),
      secondaryBackground: const RemoveLineBackground(
        alignment: AlignmentDirectional.centerEnd,
      ),
      onDismissed: (_) => _remove(context),
      child: CartLineCard(line: line, onLongPress: () => _remove(context)),
    );
  }

  void _remove(BuildContext context) {
    context.read<CartCubit>().remove(line.itemServiceID);
  }
}
