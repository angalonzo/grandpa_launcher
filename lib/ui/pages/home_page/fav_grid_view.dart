import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../constants/custom_functions.dart';
import '../../../generated/l10n.dart';
import '../../../models/item.dart';
import '../../../providers/settings_provider.dart';
import '../../../ui/theme.dart';
import '../../common/app_description.dart';

/// Shows favourite apps or contacts as a list or a grid, as chosen in settings.
class FavItemsView extends StatelessWidget {
  const FavItemsView(
    this.favItems,
    this.itemOnClickAction, {
    this.isContacts = false,
    super.key,
  });

  final List<Item> favItems;
  final VoidItemFunction itemOnClickAction;
  final bool isContacts;

  @override
  Widget build(BuildContext context) {
    final layout = context.select<SettingsProvider, FavLayout>(
      (settings) => settings.favLayout,
    );
    return layout == FavLayout.grid
        ? FavGridView(favItems, itemOnClickAction, isContacts: isContacts)
        : FavListView(favItems, itemOnClickAction, isContacts: isContacts);
  }
}

/// One big row per item: icon, name and what it is for.
class FavListView extends StatelessWidget {
  const FavListView(
    this.favItems,
    this.itemOnClickAction, {
    this.isContacts = false,
    super.key,
  });

  final List<Item> favItems;
  final VoidItemFunction itemOnClickAction;
  final bool isContacts;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Expanded(
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        itemCount: favItems.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = favItems[index];
          final subtitle = isContacts ? item.id : describeApp(s, item);
          return Card(
            child: InkWell(
              onTap: () => itemOnClickAction(item),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    ItemIcon(
                      item,
                      size: Values.favIconSize,
                      isContact: isContacts,
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            item.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyles.favTitle,
                          ),
                          if (subtitle != null)
                            Text(
                              subtitle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyles.favSubtitle.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Two big tiles per row: the icon fills most of the tile.
class FavGridView extends StatelessWidget {
  const FavGridView(
    this.favItems,
    this.itemOnClickAction, {
    this.isContacts = false,
    super.key,
  });

  final List<Item> favItems;
  final VoidItemFunction itemOnClickAction;
  final bool isContacts;

  @override
  Widget build(BuildContext context) {
    final itemName = AutoSizeGroup();

    return Expanded(
      child: GridView.count(
        childAspectRatio: 0.95,
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        children: favItems.map((item) {
          return FavItemCard(
            item: item,
            itemOnClickAction: itemOnClickAction,
            itemName: itemName,
            isContact: isContacts,
          );
        }).toList(),
      ),
    );
  }
}

class FavItemCard extends StatelessWidget {
  const FavItemCard({
    super.key,
    required this.item,
    required this.itemOnClickAction,
    required this.itemName,
    this.isContact = false,
  });

  final Item item;
  final VoidItemFunction itemOnClickAction;
  final AutoSizeGroup itemName;
  final bool isContact;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () => itemOnClickAction(item),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
          child: Column(
            children: <Widget>[
              Expanded(
                flex: 3,
                child: LayoutBuilder(
                  builder: (_, constraints) => ItemIcon(
                    item,
                    size: constraints.biggest.shortestSide,
                    isContact: isContact,
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: AutoSizeText(
                    item.name,
                    group: itemName,
                    maxLines: 2,
                    style: TextStyles.cardTitle,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The app icon, the contact photo, or the contact's first letter.
class ItemIcon extends StatelessWidget {
  const ItemIcon(
    this.item, {
    required this.size,
    this.isContact = false,
    super.key,
  });

  final Item item;
  final double size;
  final bool isContact;

  @override
  Widget build(BuildContext context) {
    final icon = item.icon;
    if (icon != null && icon.isNotEmpty) {
      final image = Image.memory(
        icon,
        width: size,
        height: size,
        fit: BoxFit.contain,
        gaplessPlayback: true,
      );
      return isContact ? ClipOval(child: image) : image;
    }
    final scheme = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: scheme.tertiaryContainer,
      foregroundColor: scheme.onTertiaryContainer,
      child: isContact
          ? Text(
              item.name.characters.first.toUpperCase(),
              style: TextStyle(
                fontSize: size * 0.45,
                fontWeight: FontWeight.w700,
              ),
            )
          : Icon(Icons.apps_rounded, size: size * 0.55),
    );
  }
}
