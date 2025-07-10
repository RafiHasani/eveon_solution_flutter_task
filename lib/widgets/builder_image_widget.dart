import 'package:eveon_solution_flutter_task/models/item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

SizedBox buildImage(Item item) {
  return SizedBox(
    height: 200.h,
    width: 180.w,
    child: AspectRatio(
      aspectRatio: 9 / 16,
      child: Positioned.directional(
        textDirection: TextDirection.ltr,
        child: Image.asset('assets/images/${item.img}.png', fit: BoxFit.cover),
      ),
    ),
  );
}

SizedBox buildImageList(Item item) {
  return SizedBox(
    height: 180.h,
    width: 180.w,
    child: Image.asset('assets/images/${item.img}.png', fit: BoxFit.cover),
  );
}
