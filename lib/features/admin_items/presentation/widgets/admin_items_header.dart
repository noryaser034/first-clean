import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/page_heading.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_dimens.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/add_item_button.dart';
import 'package:flutter/widgets.dart';

class AdminItemsHeader extends StatelessWidget {
  const AdminItemsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: PageHeading(
            title: AdminItemStrings.title,
            subtitle: AdminItemStrings.subtitle,
          ),
        ),
        SizedBox(width: AppDimens.s12),
        Padding(
          padding: EdgeInsets.only(top: AdminItemDimens.addButtonTop),
          child: AddItemButton(),
        ),
      ],
    );
  }
}
