import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/providers/filter_providers.dart';
import 'package:meals_app/providers/meals_provider.dart';

class FavoriteMealsNotifier extends StateNotifier<List<Meal>>{
  FavoriteMealsNotifier(): super([]);

  String toggleMealFavoretisStatus(Meal meal){
    final isFavoriteMeal = state.contains(meal);
    if(isFavoriteMeal){
         state = state.where((element) => element.id != meal.id,).toList();
         return "removed from favorite succesfully";

    }else{
     state = [...state ,meal];
     return "marked favorite succesfully";
    }
  }
}

final favoriteMealsProvider = StateNotifierProvider<FavoriteMealsNotifier,List<Meal>>((ref){
  return FavoriteMealsNotifier();
});

final filterdMealProvider = Provider((ref) {
   final meals =ref.watch(mealsProvider);
   final filters= ref.watch(filterprovider);

   return meals.where((meal) {
      if (filters[Filter.glutenFree]! && !meal.isGlutenFree) {
        return false;
      }
      if (filters[Filter.lacotoseFree]! && !meal.isLactoseFree) {
        return false;
      }
      if (filters[Filter.vegtarianFree]! && !meal.isVegetarian) {
        return false;
      }
      if (filters[Filter.veganFree]! && !meal.isVegan) {
        return false;
      }
      return true;
    }).toList();
},);

