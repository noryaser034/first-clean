import 'package:go_router/go_router.dart';

extension ShellNavigation on StatefulNavigationShell {
  void selectTab(int index) =>
      goBranch(index, initialLocation: index == currentIndex);
}
