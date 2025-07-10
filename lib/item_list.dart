// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:eveon_solution_flutter_task/blocs/banners_bloc/banner_cubit.dart';
import 'package:eveon_solution_flutter_task/blocs/banners_bloc/banner_state.dart';
import 'package:eveon_solution_flutter_task/blocs/item_bloc/item_cubit.dart';
import 'package:eveon_solution_flutter_task/blocs/item_bloc/item_state.dart';
import 'package:eveon_solution_flutter_task/common/enums.dart';
import 'package:eveon_solution_flutter_task/widgets/dot_indicator.dart';
import 'package:eveon_solution_flutter_task/widgets/item_list_widget.dart';
import 'package:eveon_solution_flutter_task/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemList extends StatefulWidget {
  static final String path = '/ItemList';

  const ItemList({super.key});

  @override
  State<ItemList> createState() => _ItemListState();
}

class _ItemListState extends State<ItemList> {
  late PageController controller;
  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    controller = PageController(initialPage: 0);

    Timer.periodic(Duration(seconds: 5), (timer) {
      if (controller.page == 3) {
        controller.animateToPage(
          0,
          duration: Duration(seconds: 1),
          curve: Curves.linear,
        );
      } else {
        controller.nextPage(
          duration: Duration(seconds: 1),
          curve: Curves.linearToEaseOut,
        );
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ItemCubit itemCubit = context.read<ItemCubit>();
    final bannerWidget = BlocBuilder<BannerCubit, BannerListingState>(
      builder: (context, state) {
        final banners = state.bannersList;
        return Stack(
          children: [
            Card(
              color: Colors.green.shade100,
              elevation: 0.1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(8.r),
              ),
              child: SizedBox.expand(),
            ),
            LoadingWidget(
              isLoading: state.state == InvokeState.loading,
              child: PageView.builder(
                onPageChanged: (value) {
                  setState(() {
                    currentPage = value;
                  });
                },
                controller: controller,
                itemCount: banners?.length ?? 0,
                itemBuilder: (context, index) {
                  final banner = banners?[index];
                  return Padding(
                    padding: EdgeInsets.all(16.r),
                    child: Column(
                      spacing: 8.h,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          banner?.title ?? '',
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                            height: 1.5,
                            color: Colors.black,
                          ),
                        ),

                        Text(
                          banner?.subTitle ?? '',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            height: 1.2,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        8.verticalSpace,
                      ],
                    ),
                  );
                },
              ),
            ),

            PositionedDirectional(
              bottom: 8.h,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 1.sw / 2.3),
                child: PageIndicatorDoted(
                  count: banners?.length ?? 0,
                  index: currentPage,
                ),
              ),
            ),
          ],
        );
      },
    );
    return BlocBuilder<ItemCubit, ItemListingState>(
      builder: (context, state) {
        final items = state.itemList ?? [];
        return LoadingWidget(
          isLoading: state.state == InvokeState.loading,
          child: Scaffold(
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(50.h),
              child: Padding(
                padding: EdgeInsets.only(top: 50.h, bottom: 16.h),
                child: Center(
                  child: Text(
                    'Eveon Solutions Task',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    20.verticalSpace,
                    SizedBox(height: 160.h, child: bannerWidget),
                    8.verticalSpace,
                    Expanded(
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: items.length,
                        itemBuilder: (c, index) {
                          final item = items[index];
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ItemListWidget(
                              item: item,
                              makeLike: (item) {
                                itemCubit.makeLike(item);
                              },
                              addButton: (item) {},
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
