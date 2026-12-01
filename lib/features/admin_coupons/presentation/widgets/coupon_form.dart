import 'package:first_clean/features/admin_coupons/presentation/coupon_controllers.dart';
import 'package:first_clean/features/admin_coupons/presentation/cubits/coupon_form_cubit.dart';
import 'package:first_clean/features/admin_coupons/presentation/widgets/coupon_content.dart';
import 'package:first_clean/features/admin_coupons/presentation/widgets/coupon_listener.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CouponForm extends StatefulWidget {
  const CouponForm({super.key});

  @override
  State<CouponForm> createState() => _CouponFormState();
}

class _CouponFormState extends State<CouponForm> {
  var _formKey = GlobalKey<FormState>();
  var _controllers = CouponControllers();

  @override
  void dispose() {
    _controllers.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<CouponFormCubit>().save(
      code: _controllers.trimmedCode,
      value: _controllers.discount,
      maxUses: _controllers.uses,
    );
  }

  void _clear() {
    final used = _controllers;
    setState(() {
      _formKey = GlobalKey<FormState>();
      _controllers = CouponControllers();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => used.dispose());
  }

  @override
  Widget build(BuildContext context) {
    return CouponListener(
      onSaved: _clear,
      child: Form(
        autovalidateMode: AutovalidateMode.onUserInteractionIfError,
        key: _formKey,
        child: CouponContent(controllers: _controllers, onSubmit: _submit),
      ),
    );
  }
}
