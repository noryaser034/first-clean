import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/widgets/sheet_frame.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_tag_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_tag_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_tag_state.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/item_tag_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemTagSheet extends StatelessWidget {
  const ItemTagSheet({super.key});

  static Future<bool?> show(BuildContext context, {required int orderItemId}) =>
      showModalBottomSheet<bool>(
        context: context,
        useRootNavigator: true,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: AppColors.background,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheet),
        builder: (_) => BlocProvider(
          create: (_) => getIt<ItemTagCubit>(param1: orderItemId)..load(),
          child: const ItemTagSheet(),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return BlocListener<ItemTagCubit, ItemTagState>(
      listenWhen: (_, state) => state is ItemTagAssigned,
      listener: (context, _) => Navigator.of(context).pop(true),
      child: const SheetFrame(
        title: AdminTagStrings.sheetTitle,
        child: ItemTagBody(),
      ),
    );
  }
}
