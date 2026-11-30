import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/days_formatter.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/invoice_card.dart';
import 'package:first_clean/core/widgets/radio_card.dart';
import 'package:first_clean/features/kit/presentation/kit_strings.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_section.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_value.dart';
import 'package:flutter/material.dart';

class KitCards extends StatelessWidget {
  const KitCards({super.key});

  @override
  Widget build(BuildContext context) {
    return KitSection(
      title: KitStrings.cards,
      children: [
        AppCard(child: Text(KitStrings.order, style: AppTextStyles.bodyStrong)),
        for (final (title, days, price) in const [
          (KitStrings.washAndIron, 2, 25),
          (KitStrings.ironOnly, 1, 15),
        ])
          KitValue<bool>(
            initial: days == 2,
            builder: (value, onChanged) => RadioCard(
              title: title,
              subtitle:
                  '${KitStrings.readyWithin} ${DaysFormatter.format(days)}',
              trailingText: MoneyFormatter.format(price),
              isSelected: value,
              onTap: () => onChanged(!value),
            ),
          ),
        RadioCard(
          title: KitStrings.addressTitle,
          subtitle: KitStrings.addressDetails,
          titleStyle: AppTextStyles.bodySmallStrong,
          isSelected: true,
          onTap: () {},
        ),
        const InvoiceCard(subTotal: 65, discount: 6.5, total: 58.5),
      ],
    );
  }
}
