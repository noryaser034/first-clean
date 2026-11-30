import 'package:flutter/material.dart';

typedef KitValueBuilder<T> = Widget Function(
  T value,
  ValueChanged<T> onChanged,
);

class KitValue<T> extends StatefulWidget {
  const KitValue({required this.initial, required this.builder, super.key});

  final T initial;
  final KitValueBuilder<T> builder;

  @override
  State<KitValue<T>> createState() => _KitValueState<T>();
}

class _KitValueState<T> extends State<KitValue<T>> {
  late final _notifier = ValueNotifier<T>(widget.initial);

  @override
  void dispose() {
    _notifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<T>(
    valueListenable: _notifier,
    builder: (_, value, _) =>
        widget.builder(value, (next) => _notifier.value = next),
  );
}
