import 'package:eveon_solution_flutter_task/item_details.dart';
import 'package:eveon_solution_flutter_task/models/item.dart';
import 'package:eveon_solution_flutter_task/widgets/builder_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eveon_solution_flutter_task/widgets/icon_button_widget.dart';

class ItemListWidget extends StatelessWidget {
  final Item item;
  final Function(Item isLiked) makeLike;
  final Function(Item item) addButton;

  const ItemListWidget({
    super.key,
    required this.item,
    required this.makeLike,
    required this.addButton,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24.r),
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (c) => ItemDetails(item: item)),
            );
          },
          child: Container(
            padding: EdgeInsets.all(4.r),
            height: 280.h,
            width: 220.w,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(offset: Offset(1, 1), blurRadius: 1, spreadRadius: 1),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: AlignmentDirectional.topEnd,
                  child: IconButton(
                    onPressed: () {
                      makeLike(item);
                    },
                    icon: ImageIconWidget(
                      img: item.isLiked
                          ? 'assets/icons/heart1.png'
                          : 'assets/icons/heart2.png',
                    ),
                  ),
                ),
                Hero(tag: item, child: buildImageList(item)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12.sp,
                          color: Colors.black,
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          RichText(
                            text: TextSpan(
                              text: item.price.toString(),
                              style: TextStyle(color: Colors.black),
                              children: [
                                TextSpan(
                                  text: '  ${item.currency}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: addButton(item),
                            icon: Icon(Icons.add_circle_rounded),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
