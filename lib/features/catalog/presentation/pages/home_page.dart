import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/features/catalog/presentation/cubits/home_cubit.dart';
import 'package:first_clean/features/catalog/presentation/widgets/home_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HomeCubit>(),
      child: const Scaffold(body: SafeArea(bottom: false, child: HomeBody())),
    );
  }
}
