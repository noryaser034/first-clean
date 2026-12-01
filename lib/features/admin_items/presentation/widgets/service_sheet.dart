import 'package:first_clean/core/widgets/sheet_frame.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/item_action_cubit.dart';
import 'package:first_clean/features/admin_items/presentation/service_controllers.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_action_error.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_save_button.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/service_fields.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceSheet extends StatefulWidget {
  const ServiceSheet({required this.item, this.service, super.key});

  final Item item;
  final ItemService? service;

  @override
  State<ServiceSheet> createState() => _ServiceSheetState();
}

class _ServiceSheetState extends State<ServiceSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _controllers = ServiceControllers(widget.service);

  @override
  void dispose() {
    _controllers.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final action = context.read<ItemActionCubit>();
    final service = widget.service;
    service == null
        ? action.createService(_controllers.newService(widget.item.itemID))
        : action.updateService(_controllers.change(service.itemServiceID));
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.service;
    return SheetFrame(
      title: service == null
          ? AdminItemStrings.newServiceTitle(widget.item.itemName)
          : AdminItemStrings.editTitle(service.serviceName),
      child: Form(
        autovalidateMode: AutovalidateMode.onUserInteractionIfError,
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ServiceFields(controllers: _controllers, hasName: service == null),
            const ItemActionError(),
            ItemSaveButton(onPressed: _submit),
          ],
        ),
      ),
    );
  }
}
