import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:new_app/providers/bottom_navbar_provider.dart';
import 'package:new_app/providers/favorites_provider.dart';
import 'package:new_app/services/router_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'theme/app_theme.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  initializeDateFormatting('fr_FR');

  SharedPreferences prefs = await SharedPreferences.getInstance();
  if (!prefs.containsKey('favorites')) {
    await prefs.setStringList('favorites', []);
  }
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => BottomNavbarProvider()),
        ChangeNotifierProvider(
          create: (context) => FavoritesProvider()..load(),
        ),
      ],
      child: App(),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Pause Guitare',
      theme: AppTheme().getTheme(),
      // home: HomeScreen(),
      routerConfig: RouterService().get(),
    );
  }
}
