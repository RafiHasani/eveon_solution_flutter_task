// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:eveon_solution_flutter_task/blocs/banners_bloc/banner_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:eveon_solution_flutter_task/blocs/item_bloc/item_cubit.dart';

class Provider extends StatelessWidget {
  final Widget child;

  const Provider({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (c) => BannerCubit()),
        BlocProvider(create: (c) => ItemCubit()),
      ],
      child: child,
    );
  }
}
