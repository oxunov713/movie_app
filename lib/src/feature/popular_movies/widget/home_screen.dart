import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../common/style/app_colors.dart';
import '../../../common/style/app_icons.dart';
import '../../../common/util/custom_extension.dart';
import '../../../common/widget/language_inherit.dart';
import '../../search/widget/search_screen.dart';
import '../../watch_list/widget/watch_list_screen.dart';
import 'home_scope.dart';
import 'popular_movie_screen.dart';

/// {@template home_screen}
/// HomeScreen widget.
/// {@endtemplate}
class HomeScreen extends StatelessWidget {
  /// {@macro home_screen}
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = HomeScope.of(context, listen: true);

    return Scaffold(
      backgroundColor: AppColors.main,
      appBar: AppBar(
        backgroundColor: AppColors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          switch (state.pageNumber) {
            0 => context.l10n.whatToWatch,
            1 => 'Search',
            2 => 'Watch list',
            _ => '',
          },
          style: context.textTheme.titleMedium?.copyWith(
            color: AppColors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => showDialog(
              context: context,
              builder: (context) => AlertDialog.adaptive(
                title: const Text('Choose language'),
                actions: [
                  TextButton(
                    onPressed: () async {
                      LanguageInherit.controllerOf(context).changeLocale(const Locale('en'));
                      if (context.mounted) {
                        Navigator.pop(context);
                      }
                    },
                    child: const Text('English'),
                  ),
                  TextButton(
                    onPressed: () async {
                      LanguageInherit.controllerOf(context).changeLocale(const Locale('uz'));
                      if (context.mounted) {
                        Navigator.pop(context);
                      }
                    },
                    child: const Text('O`zbekcha'),
                  ),
                ],
              ),
            ),
            icon: const Icon(Icons.language),
          ),
        ],
      ),
      body: PageView(
        controller: state.controller,
        physics: const NeverScrollableScrollPhysics(),
        children: const [
          PopularMovieScreen(),
          SearchScreen(),
          WatchListScreen(),
        ],
      ),
      bottomNavigationBar: ColoredBox(
        color: AppColors.blue,
        child: Padding(
          padding: const EdgeInsets.only(top: 2.0),
          child: NavigationBar(
            onDestinationSelected: state.pageChange,
            selectedIndex: state.pageNumber,
            destinations: [
              NavigationDestination(
                icon: SvgPicture.asset(AppIcons.home),
                selectedIcon: SvgPicture.asset(
                  AppIcons.home,
                  colorFilter: const ColorFilter.mode(
                    AppColors.blue,
                    BlendMode.srcATop,
                  ),
                ),
                label: 'Home',
              ),
              NavigationDestination(
                icon: SvgPicture.asset(AppIcons.search),
                selectedIcon: SvgPicture.asset(
                  AppIcons.search,
                  colorFilter: const ColorFilter.mode(
                    AppColors.blue,
                    BlendMode.srcATop,
                  ),
                ),
                label: 'Search',
              ),
              NavigationDestination(
                icon: SvgPicture.asset(AppIcons.save),
                selectedIcon: SvgPicture.asset(
                  AppIcons.save,
                  colorFilter: const ColorFilter.mode(
                    AppColors.blue,
                    BlendMode.srcATop,
                  ),
                ),
                label: 'Save',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
