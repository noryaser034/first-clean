import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/catalog/presentation/widgets/cart_button.dart';
import 'package:first_clean/features/catalog/presentation/widgets/home_greeting.dart';
import 'package:flutter/widgets.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: HomeGreeting()),
        SizedBox(width: AppDimens.s12),
        Padding(
          padding: EdgeInsets.only(top: AppDimens.s6),
          child: CartButton(),
        ),
      ],
    );
  }
}
