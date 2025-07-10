import 'dart:convert';

import 'package:eveon_solution_flutter_task/models/item.dart';
import 'package:flutter/services.dart';

import '../models/banner.dart';

class Constants {
  static final Constants _constants = Constants._internal();

  Constants._internal();

  factory Constants() {
    return _constants;
  }

  Future<List<Banner>> loadMockBanners() async {
    final jsonStr = await rootBundle.loadString(
      'assets/flower_shop_banners.json',
    );
    final List<dynamic> data = json.decode(jsonStr);
    return data.map((e) => Banner.fromMap(e)).toList();
  }

  Future<List<Item>> loadMockItems() async {
    final jsonStr = await rootBundle.loadString('assets/mock_api_items.json');
    final List<dynamic> data = json.decode(jsonStr);
    return data.map((e) => Item.fromMap(e)).toList();
  }
}
