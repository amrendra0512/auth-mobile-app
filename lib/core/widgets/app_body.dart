import 'package:flutter/material.dart';

class AppBody extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;

  const AppBody({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(32),
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: padding,
        child: child,
      ),
    );
  }
}
