import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/widgets/app_top_bar.dart';
import 'package:first_clean/features/catalog/presentation/cubits/catalog_cubit.dart';
import 'package:first_clean/features/catalog/presentation/widgets/item_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemPage extends StatelessWidget {
  const ItemPage({required this.itemId, super.key});

  final int? itemId;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<CatalogCubit>().state;
    return Scaffold(
      appBar: AppTopBar(
        title: state.itemById(itemId)?.itemName ?? AppStrings.itemServices,
      ),
      body: ItemBody(itemId: itemId, state: state),
    );
  }
}
