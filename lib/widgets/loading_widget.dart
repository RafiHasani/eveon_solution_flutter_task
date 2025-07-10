// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class LoadingWidget extends StatefulWidget {
  Widget child;
  bool isLoading;
  LoadingWidget({super.key, required this.child, required this.isLoading});

  @override
  State<LoadingWidget> createState() => _LoadingWidgetState();
}

class _LoadingWidgetState extends State<LoadingWidget> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (widget.isLoading)
          Center(child: CircularProgressIndicator.adaptive()),
      ],
    );
  }
}
