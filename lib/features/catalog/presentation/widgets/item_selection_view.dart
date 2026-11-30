import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/presentation/cubits/item_selection_cubit.dart';
import 'package:first_clean/features/catalog/presentation/cubits/item_selection_state.dart';
import 'package:first_clean/features/catalog/presentation/widgets/item_content.dart';
import 'package:first_clean/features/catalog/presentation/widgets/item_panel.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemSelectionView extends StatelessWidget {
  const ItemSelectionView({required this.item, super.key});

  final Item item;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ItemSelectionCubit>(param1: item),
      child: BlocBuilder<ItemSelectionCubit, ItemSelectionState>(
        builder: (context, state) => Column(
          children: [
            Expanded(child: ItemContent(state: state)),
            ItemPanel(line: state.cartLine),
          ],
        ),
      ),
    );
  }
}
