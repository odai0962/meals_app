import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meals_app/screens.dart/tabs_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final kColorScheme = ColorScheme.fromSeed(seedColor: Colors.red);
final kDarkColorScheme = ColorScheme.fromSeed(
  seedColor: Colors.red,
  brightness: Brightness.dark,
);
var theme = ThemeData().copyWith(
  textTheme: GoogleFonts.latoTextTheme(),
  colorScheme: kColorScheme,
);
var darkTheme = ThemeData.dark().copyWith(
  textTheme: GoogleFonts.latoTextTheme(),
  colorScheme: kDarkColorScheme,
);
void main() {
  runApp(const ProviderScope(child: App()));
}

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: theme, home: TabsScreen());
  }
}
