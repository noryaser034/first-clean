import 'package:first_clean/core/widgets/status_option.dart';

abstract final class KitStatuses {
  static const options = [
    StatusOption(id: 1, name: 'Pending'),
    StatusOption(id: 2, name: 'InProgress'),
    StatusOption(id: 3, name: 'Washing'),
    StatusOption(id: 4, name: 'Ironing'),
    StatusOption(id: 5, name: 'Ready'),
    StatusOption(id: 6, name: 'Delivered'),
    StatusOption(id: 7, name: 'Unknown'),
  ];
}
