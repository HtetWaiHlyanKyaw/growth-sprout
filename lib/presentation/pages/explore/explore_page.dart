import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/explore/widgets/explore_filter_bottom_sheet.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/explore/widgets/explore_search_bar.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/explore/widgets/explore_sort_bottom_sheet.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/buttons/icon_text_button.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/constants/app_spacings.dart';
import '../../shared_widgets/buttons/cart_button.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Scaffold(
        appBar: AppBar(
          title: Padding(
            padding: const EdgeInsets.only(left: AppSpacings.xs),
            child: Text('Explore Now'),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: AppSpacings.lg),
              child: CartButton(itemCount: 0),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacings.lg),

            child: Column(
              children: [
                ExploreSearchBar(),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Text(
                        'History',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontSize: Theme.of(
                            context,
                          ).textTheme.titleSmall!.fontSize,
                        ),
                      ),
                    ),
                    // IconButton(
                    //   onPressed: () {},
                    //   icon: Icon(
                    //     Iconsax.trash,
                    //     color: Theme.of(context).colorScheme.secondary,
                    //   ),
                    // ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Clear',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                    ),
                  ],
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconTextButton(
                      icon: Iconsax.setting_4,
                      title: 'Filter',
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (BuildContext context) => BottomSheet(
                            onClosing: () {},
                            builder: (_) => ExploreFilterBottomSheet(),
                          ),
                        );
                      },
                    ),
                    SizedBox(width: AppSpacings.md),
                    IconTextButton(
                      icon: Iconsax.sort,
                      title: 'Sort',
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (BuildContext context) => BottomSheet(
                            onClosing: () {},
                            builder: (_) => ExploreSortBottomSheet(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
