import 'package:flutter/material.dart';

import '../../feature/popular_movies/widget/home_scope.dart';
import '../localization/app_localizations.dart';
import '../style/app_colors.dart';
import 'language_inherit.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return LanguageInherit(
      notifier: LanguageController(),
      child: Builder(builder: (context) {
        final langInherit = LanguageInherit.controllerOf(context, listen: true);
        return MaterialApp(
          title: 'MovieApp',
          debugShowCheckedModeBanner: false,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: langInherit.locale,
          theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: AppColors.main,
            fontFamily: 'Poppins',
            appBarTheme: const AppBarTheme(
                iconTheme: IconThemeData(
              color: AppColors.white,
            )),
            navigationBarTheme: const NavigationBarThemeData(
              labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
              elevation: 2,
              backgroundColor: AppColors.main,
              indicatorColor: AppColors.main,
              indicatorShape: CircleBorder(),
              labelTextStyle: MaterialStatePropertyAll(
                TextStyle(
                  color: AppColors.blue,
                ),
              ),
            ),
          ),
          home: const HomeScope(),
        );
      }),
    );
  }
}
