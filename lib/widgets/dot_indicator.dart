import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PageIndicatorDoted extends StatelessWidget {
  const PageIndicatorDoted({
    super.key,
    required this.count,
    required this.index,
  });

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 4,
      children: [
        for (int i = 0; i < count; i++)
          Container(
            height: 6.h,
            width: 6.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: index == i ? Colors.black : Colors.grey.shade400,
            ),
            child: SizedBox.expand(),
          ),
      ],
    );
  }
}
