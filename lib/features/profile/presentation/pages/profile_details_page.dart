import 'package:first_clean/core/widgets/app_top_bar.dart';
import 'package:first_clean/features/profile/presentation/profile_strings.dart';
import 'package:first_clean/features/profile/presentation/widgets/profile_details.dart';
import 'package:flutter/material.dart';

class ProfileDetailsPage extends StatelessWidget {
  const ProfileDetailsPage({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
    appBar: AppTopBar(title: ProfileStrings.personalInfo),
    body: ProfileDetails(),
  );
}
