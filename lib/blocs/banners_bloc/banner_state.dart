import 'package:equatable/equatable.dart';
import 'package:eveon_solution_flutter_task/common/enums.dart';
import 'package:eveon_solution_flutter_task/models/banner.dart';

class BannerListingState extends Equatable {
  final List<Banner>? bannersList;
  final InvokeState state;
  final String? errorMessage;

  const BannerListingState({
    this.bannersList,
    required this.state,
    this.errorMessage,
  });

  BannerListingState copyWith({
    List<Banner>? bannersList,
    InvokeState? state,
    String? errorMessage,
  }) {
    return BannerListingState(
      bannersList: bannersList ?? this.bannersList,
      state: state ?? this.state,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [bannersList, state, errorMessage];
}
