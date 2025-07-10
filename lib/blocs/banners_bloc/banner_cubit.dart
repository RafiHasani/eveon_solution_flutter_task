import 'package:eveon_solution_flutter_task/blocs/banners_bloc/banner_state.dart';
import 'package:eveon_solution_flutter_task/common/constants.dart';
import 'package:eveon_solution_flutter_task/common/enums.dart';
import 'package:eveon_solution_flutter_task/models/banner.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BannerCubit extends Cubit<BannerListingState> {
  BannerCubit() : super(BannerListingState(state: InvokeState.ideal)) {
    getBanners();
  }

  Future<void> getBanners() async {
    try {
      final List<Banner> items = await Constants().loadMockBanners();
      emit(state.copyWith(state: InvokeState.loading));
      await Future.delayed(const Duration(seconds: 3));

      // Simulate data load

      emit(state.copyWith(bannersList: items, state: InvokeState.loaded));
    } catch (e) {
      emit(
        state.copyWith(state: InvokeState.error, errorMessage: e.toString()),
      );
    }
  }
}
