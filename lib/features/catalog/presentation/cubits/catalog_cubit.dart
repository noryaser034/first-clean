import 'package:first_clean/features/catalog/domain/usecases/get_orderable_items.dart';
import 'package:first_clean/features/catalog/presentation/cubits/catalog_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class CatalogCubit extends Cubit<CatalogState> {
  CatalogCubit(this._getItems) : super(const CatalogState.loading());

  final GetOrderableItems _getItems;

  Future<void> load() async {
    if (state is! CatalogLoaded) emit(const CatalogState.loading());
    final result = await _getItems();
    if (isClosed) return;
    emit(result.match(CatalogState.failed, CatalogState.loaded));
  }
}
