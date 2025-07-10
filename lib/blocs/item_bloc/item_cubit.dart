// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:eveon_solution_flutter_task/blocs/item_bloc/item_state.dart';
import 'package:eveon_solution_flutter_task/common/constants.dart';
import 'package:eveon_solution_flutter_task/common/enums.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eveon_solution_flutter_task/models/item.dart';

class ItemCubit extends Cubit<ItemListingState> {
  ItemCubit() : super(ItemListingState(state: InvokeState.ideal)) {
    getItems();
  }

  Future<void> getItems() async {
    try {
      final List<Item> items = await Constants().loadMockItems();
      emit(state.copyWith(state: InvokeState.loading));
      await Future.delayed(const Duration(seconds: 3));

      emit(state.copyWith(itemList: items, state: InvokeState.loaded));
    } catch (e) {
      emit(
        state.copyWith(state: InvokeState.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> makeLike(Item item) async {
    emit(state.copyWith(state: InvokeState.loadMore));
    var items = state.itemList;

    emit(state.copyWith(itemList: items, state: InvokeState.done));
  }

  Future<void> getItem(int id) async {
    try {
      emit(state.copyWith(state: InvokeState.loading));
      await Future.delayed(const Duration(seconds: 3));

      emit(state.copyWith(state: InvokeState.done));
    } catch (e) {
      emit(
        state.copyWith(state: InvokeState.error, errorMessage: e.toString()),
      );
    }
  }
}
