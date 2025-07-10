import 'package:eveon_solution_flutter_task/item_details.dart';
import 'package:eveon_solution_flutter_task/item_list.dart';
import 'package:eveon_solution_flutter_task/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(Provider(child: const MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.grey.shade100,
          primarySwatch: Colors.grey,
          primaryColor: Colors.grey,
          textTheme: Typography.englishLike2018.apply(fontSizeFactor: 1),
        ),
        routes: {
          '/': (context) => ItemList(),
          '/ItemDetails': (context) => ItemDetails(),
        },
      ),
    );
  }
}
