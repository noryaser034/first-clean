import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/bottom_action.dart';
import 'package:first_clean/features/addresses/presentation/address_controllers.dart';
import 'package:first_clean/features/addresses/presentation/cubits/new_address_cubit.dart';
import 'package:first_clean/features/addresses/presentation/widgets/address_fields.dart';
import 'package:first_clean/features/addresses/presentation/widgets/address_hero.dart';
import 'package:first_clean/features/addresses/presentation/widgets/save_address_button.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewAddressForm extends StatefulWidget {
  const NewAddressForm({super.key});

  @override
  State<NewAddressForm> createState() => _NewAddressFormState();
}

class _NewAddressFormState extends State<NewAddressForm> {
  final _formKey = GlobalKey<FormState>();
  final _controllers = AddressControllers();

  @override
  void dispose() {
    _controllers.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<NewAddressCubit>().save(_controllers.address);
  }

  @override
  Widget build(BuildContext context) {
    return BottomAction(
      action: SaveAddressButton(onPressed: _submit),
      child: Form(
        autovalidateMode: AutovalidateMode.onUserInteractionIfError,
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: AppDimens.s8),
            const AddressHero(),
            const SizedBox(height: AppDimens.s10),
            AddressFields(controllers: _controllers),
          ],
        ),
      ),
    );
  }
}
