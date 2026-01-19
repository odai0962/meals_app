import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/providers/favorite_provider.dart';
import 'package:meals_app/providers/filter_providers.dart';
import 'package:meals_app/screens.dart/categories_screen.dart';
import 'package:meals_app/screens.dart/filter_screen.dart';
import 'package:meals_app/screens.dart/meals_screen.dart';
import 'package:meals_app/widgets/main_drawer.dart';

const kinitialFilters = {
  Filter.glutenFree: false,
  Filter.lacotoseFree: false,
  Filter.vegtarianFree: false,
  Filter.veganFree: false,
};

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});
  @override
  ConsumerState<TabsScreen> createState() {
    return _TabsScreenState();
  }
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  int selectedTabIndex = 0;
  void selectedPage(int index) {
    setState(() {
      selectedTabIndex = index;
    });
  }

  void setScreen(String id) async {
    Navigator.pop(context);
    if (id == "Filter") {
      await Navigator.of(context)
          .push(
            MaterialPageRoute(
              builder: (context) =>
                const  FilterScreen(),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
   final filteredMeals= ref.watch(filterdMealProvider);
    Widget screen = CategoriesScreen(
      availableMeals: filteredMeals,
    );
    String title = "Categories";
    if (selectedTabIndex == 1) {
      final favoritesMeals = ref.watch(favoriteMealsProvider);
      screen = MealsScreen(
        meals: favoritesMeals,
      );
      title = "Favorites";
    }
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: screen,
      drawer: MainDrawer(onSelectScreen: setScreen),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedTabIndex,
        onTap: selectedPage,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: "Categories",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "Favorites"),
        ],
      ),
    );
  }
}
