import 'package:first_clean/core/config/app_config.dart';
import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_search_field.dart';
import 'package:first_clean/core/widgets/section_header.dart';
import 'package:first_clean/features/catalog/presentation/catalog_dimens.dart';
import 'package:first_clean/features/catalog/presentation/catalog_strings.dart';
import 'package:first_clean/features/catalog/presentation/cubits/home_cubit.dart';
import 'package:first_clean/features/catalog/presentation/widgets/home_header.dart';
import 'package:first_clean/features/catalog/presentation/widgets/promo_banner.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeTop extends StatelessWidget {
  const HomeTop({super.key});

  @override
  Widget build(BuildContext context) {
    final home = context.read<HomeCubit>();
    return Column(
      children: [
        const HomeHeader(),
        const SizedBox(height: AppDimens.s14),
        AppSearchField(hint: CatalogStrings.searchHint, onChanged: home.search),
        const SizedBox(height: AppDimens.s16),
        if (AppConfig.showPromoBanner) ...const [
          PromoBanner(),
          SizedBox(height: AppDimens.s12),
        ],
        SectionHeader(
          title: AppStrings.items,
          isLarge: true,
          actionLabel: CatalogStrings.showAll,
          onAction: home.showAll,
        ),
        const SizedBox(height: CatalogDimens.gridTop),
      ],
    );
  }
}
