import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/section_header.dart';
import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:first_clean/features/cart/presentation/cart_dimens.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:first_clean/features/cart/presentation/widgets/dismissible_cart_line.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class CartLines extends StatelessWidget {
  const CartLines({required this.lines, super.key});

  final List<CartLine> lines;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionHeader(
          title: CartStrings.pieces,
          actionLabel: CartStrings.addItem,
          onAction: () => context.go(Routes.home),
        ),
        const SizedBox(height: CartDimens.headerGap),
        Column(
          spacing: CartDimens.lineGap,
          children: [
            for (final line in lines)
              DismissibleCartLine(
                key: ValueKey(line.itemServiceID),
                line: line,
              ),
          ],
        ),
      ],
    );
  }
}
