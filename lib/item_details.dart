// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:eveon_solution_flutter_task/widgets/builder_image_widget.dart';
import 'package:eveon_solution_flutter_task/widgets/icon_button_widget.dart';
import 'package:flutter/material.dart';

import 'package:eveon_solution_flutter_task/models/item.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemDetails extends StatelessWidget {
  static final String path = "/ItemDetails";
  Item? item;
  ItemDetails({super.key, this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80.h),
        child: Padding(
          padding: EdgeInsets.only(top: 50.h, bottom: 20.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              IconButton.filled(
                style: ButtonStyle().copyWith(
                  backgroundColor: WidgetStateProperty.all(
                    Colors.grey.shade400,
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back),
              ),
              Spacer(),
              Text(
                'Details',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacer(),
              IconButton(
                onPressed: () {},
                icon: ImageIconWidget(
                  img: (item?.isLiked ?? false)
                      ? 'assets/icons/heart1.png'
                      : 'assets/icons/heart2.png',
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(16.r),
                    bottomRight: Radius.circular(16.r),
                  ),
                ),
                height: 300.h,
                width: 0.7.sw,
              ),

              Padding(
                padding: EdgeInsets.only(top: 50.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 32.w,
                  children: [
                    Hero(tag: item!, child: buildImage(item!)),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      spacing: 8.h,
                      children: [
                        ItemDetailsDescriptionWidget(
                          title: 'Humidity',
                          value: '${item?.humidity} %',
                          icon: 'assets/icons/humidity.png',
                        ),
                        ItemDetailsDescriptionWidget(
                          title: 'Height',
                          value: '${item?.height}',
                          icon: 'assets/icons/humidity.png',
                        ),
                        ItemDetailsDescriptionWidget(
                          title: 'Diameter',
                          value: '${item?.diameter}',
                          icon: 'assets/icons/humidity.png',
                        ),
                        ItemDetailsDescriptionWidget(
                          title: 'SunLight',
                          value: '${item?.sunlight} ',
                          icon: 'assets/icons/humidity.png',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item?.title ?? '',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                8.verticalSpace,
                Text(
                  item?.descritption ?? '',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ItemDetailsDescriptionWidget extends StatelessWidget {
  final String title;
  final String value;
  final String icon;

  const ItemDetailsDescriptionWidget({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      padding: EdgeInsets.all(4.r),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        boxShadow: [BoxShadow(offset: Offset(0.6, 0.6))],
        gradient: LinearGradient(
          colors: [
            Colors.grey.shade50,
            Colors.blueGrey.shade50,
            Colors.blueGrey.shade200,
          ],
        ),
      ),
      child: Row(
        children: [
          Image.asset(icon, height: 24.h, width: 24.w),
          8.horizontalSpace,
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
