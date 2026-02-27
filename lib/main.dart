import 'package:bf6stats/core/logging/logging.dart';
import 'package:bf6stats/domain/interface/stats_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/http_repository.dart';
import 'ui/pages/home_page.dart';
import 'ui/view_models/stats_viewmodel.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupLogging();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<StatsRepository>(create: (context) => GametoolsRepository()),
        ChangeNotifierProvider(
          create: (context) => StatsViewModel(context.read<StatsRepository>()),
        ),
      ],
      child: MaterialApp(
        title: 'BATTLEFIELD 6 STATS',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),
          fontFamily: 'bf',
          useMaterial3: true,
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
          ),
        ),
        darkTheme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.redAccent,
            brightness: Brightness.dark,
          ),
          fontFamily: 'bf',
          useMaterial3: true,
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
          ),
        ),
        themeMode: ThemeMode.dark,
        home: const HomePage(),
      ),
    );
  }
}
