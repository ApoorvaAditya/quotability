import 'package:flutter/material.dart';
import 'package:quotability/common/common.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/quotes/quotes.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: AppColors.primary,
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
          onPrimary: AppColors.onPrimary,
          primaryContainer: AppColors.primaryContainer,
          onPrimaryContainer: AppColors.onPrimaryContainer,
          secondary: AppColors.secondary,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          elevation: AppSizes.size4,
          centerTitle: true,
        ),
        cardTheme: CardTheme(
          color: AppColors.primaryContainer,
          elevation: AppSizes.size0,
          margin: const EdgeInsets.symmetric(
            horizontal: AppSizes.size16,
            vertical: AppSizes.size8,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.size8),
          ),
        ),
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: AppColors.onPrimary,
          selectionColor: AppColors.onPrimary.withAlpha(50),
          selectionHandleColor: AppColors.onPrimary,
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppColors.onPrimary,
          ),
        ),
        useMaterial3: true,
      ),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const QuotesScreen(),
    );
  }
}
