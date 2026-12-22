import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/widgets/empty_state.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_tag_strings.dart';
import 'package:flutter/widgets.dart';

class TagEmpty extends StatelessWidget {
  const TagEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: AppAssets.ticket,
      title: AdminTagStrings.emptyTitle,
      message: AdminTagStrings.emptyMessage,
    );
  }
}
