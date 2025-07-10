import 'package:equatable/equatable.dart';
import 'package:eveon_solution_flutter_task/common/enums.dart';
import 'package:eveon_solution_flutter_task/models/item.dart';

class ItemListingState extends Equatable {
  final List<Item>? itemList;
  final InvokeState state;
  final String? errorMessage;

  const ItemListingState({
    this.itemList,
    required this.state,
    this.errorMessage,
  });

  ItemListingState copyWith({
    List<Item>? itemList,
    InvokeState? state,
    String? errorMessage,
  }) {
    return ItemListingState(
      itemList: itemList ?? this.itemList,
      state: state ?? this.state,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [state, itemList, errorMessage];
}
