import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/admin_users/domain/entities/person.dart';
import 'package:flutter/widgets.dart';

class PersonCardText extends StatelessWidget {
  const PersonCardText({required this.person, super.key});

  final Person person;

  @override
  Widget build(BuildContext context) {
    final email = person.publicEmail;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          person.displayName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.bodyStrong,
        ),
        if (person.phone.isNotEmpty)
          Text(person.phone, style: AppTextStyles.caption),
        if (email.isNotEmpty)
          Text(
            email,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.tiny,
          ),
      ],
    );
  }
}
