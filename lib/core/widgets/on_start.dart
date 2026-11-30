import 'package:flutter/widgets.dart';

class OnStart extends StatefulWidget {
  const OnStart({required this.action, required this.child, super.key});

  final ValueChanged<BuildContext> action;
  final Widget child;

  @override
  State<OnStart> createState() => _OnStartState();
}

class _OnStartState extends State<OnStart> {
  @override
  void initState() {
    super.initState();
    widget.action(context);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
