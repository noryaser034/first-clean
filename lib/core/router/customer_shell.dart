import 'package:first_clean/core/router/shell_navigation.dart';
import 'package:first_clean/core/widgets/customer_bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomerShell extends StatelessWidget {
  const CustomerShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: CustomerBottomNav(
        currentIndex: shell.currentIndex,
        onSelected: shell.selectTab,
      ),
    );
  }
}
