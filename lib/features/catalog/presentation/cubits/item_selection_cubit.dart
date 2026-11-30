import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:first_clean/features/catalog/presentation/cubits/item_selection_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ItemSelectionCubit extends Cubit<ItemSelectionState> {
  ItemSelectionCubit(@factoryParam Item item)
    : super(ItemSelectionState(item: item, service: item.services.first));

  void select(ItemService service) => emit(state.copyWith(service: service));

  void changeQuantity(int quantity) => emit(state.copyWith(quantity: quantity));
}
