import 'package:flutter/material.dart';
import '../../../models/item.dart';
import '../../../services/edit_service.dart';
import '../home_page/fav_grid_view.dart';

class ReorderWidget extends StatelessWidget {
  final EditService editService;
  final bool showId;

  const ReorderWidget(this.editService, {super.key, required this.showId});

  @override
  Widget build(BuildContext context) {
    final favItems = editService.sortedItems;

    return ReorderableListView(
      onReorderItem: (oldIndex, newIndex) =>
          // reorderFavItems expects the index before the removal.
          editService.reorderFavItems(
            oldIndex,
            newIndex > oldIndex ? newIndex + 1 : newIndex,
          ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      children: favItems
          .map(
            (item) => ReorderableCard(
              item: item,
              isContact: showId,
              key: Key(item.id),
            ),
          )
          .toList(),
    );
  }
}

class ReorderableCard extends StatelessWidget {
  const ReorderableCard({
    super.key,
    required this.item,
    this.isContact = false,
  });

  final Item item;
  final bool isContact;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Card(
        child: ListTile(
          contentPadding: const EdgeInsets.all(12),
          title: Text(item.name),
          leading: ItemIcon(item, size: 56, isContact: isContact),
          trailing: const Icon(Icons.drag_indicator_rounded, size: 36),
        ),
      ),
    );
  }
}
