import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class BackRedirect extends StatelessWidget {
  const BackRedirect({required this.location, required this.child, super.key});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go(location);
      },
      child: child,
    );
  }
}
