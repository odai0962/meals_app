import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/providers/filter_providers.dart';

class FilterScreen extends ConsumerWidget {
  const FilterScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filters = ref.watch(filterprovider);
    return Scaffold(
      appBar: AppBar(title: const Text("your filter")),
      body: Column(
        children: [
          SwitchListTile(
            value: filters[Filter.glutenFree]!,
            title: Text(
              "Gluten-free",
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            subtitle: Text(
              "only iclude gluten-free meals.",
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            activeThumbColor: Theme.of(context).colorScheme.tertiary,
            contentPadding: const EdgeInsets.only(left: 34, right: 22),
            onChanged: (value) {
              ref
                  .read(filterprovider.notifier)
                  .setFilter(Filter.glutenFree, value);
            },
          ),
          SwitchListTile(
            value: filters[Filter.lacotoseFree]!,
            title: Text(
              "Lacotose-free",
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            subtitle: Text(
              "only iclude Lacotose-free meals.",
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            activeThumbColor: Theme.of(context).colorScheme.tertiary,
            contentPadding: const EdgeInsets.only(left: 34, right: 22),
            onChanged: (value) {
              ref
                  .read(filterprovider.notifier)
                  .setFilter(Filter.lacotoseFree, value);
            },
          ),
          SwitchListTile(
            value: filters[Filter.vegtarianFree]!,
            title: Text(
              "vegtarian-free",
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            subtitle: Text(
              "only iclude vegtarian-free meals.",
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            activeThumbColor: Theme.of(context).colorScheme.tertiary,
            contentPadding: const EdgeInsets.only(left: 34, right: 22),
            onChanged: (value) {
              ref
                  .read(filterprovider.notifier)
                  .setFilter(Filter.vegtarianFree, value);
            },
          ),
          SwitchListTile(
            value: filters[Filter.veganFree]!,
            title: Text(
              "vegan-free",
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            subtitle: Text(
              "only iclude vegan-free meals.",
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            activeThumbColor: Theme.of(context).colorScheme.tertiary,
            contentPadding: const EdgeInsets.only(left: 34, right: 22),
            onChanged: (value) {
              ref
                  .read(filterprovider.notifier)
                  .setFilter(Filter.veganFree, value);
            },
          ),
        ],
      ),
    );
  }
}
