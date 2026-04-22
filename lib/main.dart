import 'package:flutter/material.dart';
import 'package:flutter_banking_app/utils/styles.dart';
import 'package:flutter_banking_app/view_models/view_models.dart';
import 'package:flutter_banking_app/widgets/bottom_nav.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ViewModel()),
      ],
      child: Consumer<ViewModel>(
        builder: (context, viewModel, _) {
          final lightScheme = ColorScheme.fromSeed(
            seedColor: Styles.greenColor,
            brightness: Brightness.light,
            surface: Styles.whiteColor,
          );
          final darkScheme = ColorScheme.fromSeed(
            seedColor: Styles.greenColor,
            brightness: Brightness.dark,
            surface: Styles.primaryColor,
          );

          return MaterialApp(
            title: 'Flutter Banking App',
            debugShowCheckedModeBanner: false,
            themeMode: viewModel.isDark ? ThemeMode.dark : ThemeMode.light,
            theme: ThemeData(
              useMaterial3: true,
              fontFamily: 'DMSans',
              colorScheme: lightScheme,
              scaffoldBackgroundColor: Styles.whiteColor,
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              fontFamily: 'DMSans',
              colorScheme: darkScheme,
              scaffoldBackgroundColor: Styles.primaryColor,
            ),
            home: const BottomNav(),
          );
        },
      ),
    );
  }
}
