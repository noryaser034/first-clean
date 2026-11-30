import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_state.dart';
import 'package:first_clean/features/catalog/presentation/catalog_strings.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeGreeting extends StatelessWidget {
  const HomeGreeting({super.key});

  @override
  Widget build(BuildContext context) {
    final firstName = context.select<SessionCubit, String?>(
      (cubit) => switch (cubit.state) {
        SessionSignedIn(:final session) => session.firstName,
        _ => null,
      },
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          CatalogStrings.greeting(firstName),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.h2,
        ),
        Text(
          CatalogStrings.question,
          style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
        ),
      ],
    );
  }
}
