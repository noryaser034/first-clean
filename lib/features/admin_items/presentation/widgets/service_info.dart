import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/days_formatter.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:flutter/widgets.dart';

class ServiceInfo extends StatelessWidget {
  const ServiceInfo({required this.service, super.key});

  final ItemService service;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            DaysFormatter.format(service.durationDays),
            style: AppTextStyles.caption,
          ),
        ),
        Text(
          MoneyFormatter.format(service.price),
          style: AppTextStyles.bodySmallStrong.copyWith(
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}
