import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:flutter/widgets.dart';

class ServiceName extends StatelessWidget {
  const ServiceName({required this.service, super.key});

  final ItemService service;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(service.serviceName, style: AppTextStyles.rowTitle),
        if (!service.isOrderable)
          Text(
            AdminItemStrings.hiddenService,
            style: AppTextStyles.tiny.copyWith(color: AppColors.danger),
          ),
      ],
    );
  }
}
