import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_top_bar.dart';
import 'package:first_clean/features/kit/presentation/kit_strings.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_bars.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_buttons.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_cards.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_fields.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_icons.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_labels.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_profile.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_selectors.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_states.dart';
import 'package:flutter/material.dart';

class KitPage extends StatelessWidget {
  const KitPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: AppTopBar(title: KitStrings.title),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: AppDimens.s32),
        child: Column(
          children: [
            KitButtons(),
            KitFields(),
            KitCards(),
            KitLabels(),
            KitSelectors(),
            KitIcons(),
            KitBars(),
            KitProfile(),
            KitStates(),
          ],
        ),
      ),
    );
  }
}
