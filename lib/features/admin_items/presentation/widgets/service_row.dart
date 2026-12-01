import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_dimens.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/item_modals.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_icon_button.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/service_info.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/service_name.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:flutter/widgets.dart';

class ServiceRow extends StatelessWidget {
  const ServiceRow({required this.item, required this.service, super.key});

  final Item item;
  final ItemService service;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: AppDimens.s20,
        end: AdminItemDimens.serviceEnd,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: AdminItemDimens.serviceRow,
        ),
        child: Row(
          children: [
            Expanded(
              flex: AdminItemDimens.serviceNameFlex,
              child: ServiceName(service: service),
            ),
            Expanded(
              flex: AdminItemDimens.serviceInfoFlex,
              child: ServiceInfo(service: service),
            ),
            ItemIconButton(
              tooltip: AdminItemStrings.editService,
              icon: const SvgIcon(
                AppAssets.edit,
                size: AdminItemDimens.editIcon,
              ),
              onTap: () => ItemModals.editService(context, item, service),
            ),
          ],
        ),
      ),
    );
  }
}
