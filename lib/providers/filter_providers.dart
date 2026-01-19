import 'package:flutter_riverpod/legacy.dart';

enum Filter { glutenFree, lacotoseFree, vegtarianFree, veganFree }

class FilterNotifier extends StateNotifier<Map<Filter, bool>> {
  FilterNotifier()
    : super({
        Filter.glutenFree: false,
        Filter.lacotoseFree: false,
        Filter.vegtarianFree: false,
        Filter.veganFree: false,
      });
  void setFilters(Map<Filter, bool> filters) {
    state = filters;
  }

  void setFilter(Filter filter, bool isActive) {
    state = {...state, filter: isActive};
  }
}

final filterprovider = StateNotifierProvider<FilterNotifier, Map<Filter, bool>>(
  (ref) => FilterNotifier(),
);
