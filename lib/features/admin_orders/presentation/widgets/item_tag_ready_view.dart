import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_tag_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_tag_state.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/confirm_tag_button.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/new_tag_form.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/tag_choices.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/tag_empty.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/tag_error.dart';
import 'package:flutter/widgets.dart';

class ItemTagReadyView extends StatelessWidget {
  const ItemTagReadyView({required this.state, super.key});

  final ItemTagReady state;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (state.tags.isEmpty)
          const TagEmpty()
        else ...[
          Text(AdminTagStrings.availableTitle, style: AppTextStyles.label),
          const SizedBox(height: AppDimens.s8),
          TagChoices(tags: state.tags, selectedId: state.selectedId),
        ],
        const SizedBox(height: AppDimens.s20),
        NewTagForm(
          isBusy: state.isAdding || state.isAssigning,
          isAdding: state.isAdding,
        ),
        TagError(failure: state.failure),
        const SizedBox(height: AppDimens.s20),
        ConfirmTagButton(state: state),
      ],
    );
  }
}
