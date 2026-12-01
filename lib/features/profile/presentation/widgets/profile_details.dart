import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/contact_card.dart';
import 'package:first_clean/core/widgets/contact_row.dart';
import 'package:first_clean/features/auth/presentation/session_context.dart';
import 'package:flutter/widgets.dart';

class ProfileDetails extends StatelessWidget {
  const ProfileDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final session = context.watchSession();
    if (session == null) return const SizedBox.shrink();
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.screenPadding,
        vertical: AppDimens.s8,
      ),
      child: ContactCard(
        rows: [
          if (session.fullName.isNotEmpty)
            ContactRow(icon: AppAssets.user, text: session.fullName),
          ContactRow(icon: AppAssets.phone, text: session.login),
        ],
      ),
    );
  }
}
