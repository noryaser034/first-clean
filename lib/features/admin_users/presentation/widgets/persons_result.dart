import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/persons_cubit.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/persons_state.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/filtered_persons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PersonsResult extends StatelessWidget {
  const PersonsResult({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersonsCubit, PersonsState>(
      builder: (context, state) => switch (state) {
        PersonsLoading() => const SliverToBoxAdapter(child: LoadingState()),
        PersonsFailed(:final failure) => SliverToBoxAdapter(
          child: ErrorState(
            message: failure.message,
            onRetry: context.read<PersonsCubit>().load,
          ),
        ),
        PersonsLoaded(:final persons) => FilteredPersons(persons: persons),
      },
    );
  }
}
