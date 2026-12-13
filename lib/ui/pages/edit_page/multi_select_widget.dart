import 'package:flutter/material.dart';
import '../../../generated/l10n.dart';
import '../../../services/edit_service.dart';
import '../../common/app_description.dart';
import '../home_page/fav_grid_view.dart';

/// Big checkbox list to choose favourites.
class MultiSelectWidget extends StatelessWidget {
  final EditService editService;
  final bool showId;

  const MultiSelectWidget(this.editService, {super.key, required this.showId});

  @override
  Widget build(BuildContext context) {
    final allItems = editService.sortedItems;
    final s = S.of(context);
    final scheme = Theme.of(context).colorScheme;

    return ListView.builder(
      itemCount: allItems.length,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      itemBuilder: (context, position) {
        final item = allItems[position];
        final isFav = editService.isFav(position);
        final subtitle = showId ? item.id : describeApp(s, item);

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: CheckboxListTile(
            key: Key(item.id),
            tileColor: isFav ? scheme.secondaryContainer : null,
            title: Text(item.name),
            subtitle: subtitle == null ? null : Text(subtitle),
            secondary: ItemIcon(item, size: 56, isContact: showId),
            value: isFav,
            onChanged: (_) => editService.toggleFav(position),
          ),
        );
      },
    );
  }
}
