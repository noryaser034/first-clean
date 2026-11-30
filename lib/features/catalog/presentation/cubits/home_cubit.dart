import 'package:first_clean/features/catalog/presentation/cubits/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState());

  void search(String query) => emit(state.copyWith(query: query));

  void showAll() => emit(state.copyWith(showsAll: true));

  void open(int itemId) => emit(state.copyWith(openedItemId: itemId));
}
