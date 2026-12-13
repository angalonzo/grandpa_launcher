import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../constants/custom_functions.dart';
import '../../../generated/l10n.dart';
import '../../../providers/app_provider.dart';
import '../../../models/item.dart';
import '../../../ui/common/loading_widget.dart';
import '../../common/app_description.dart';
import '../home_page/fav_grid_view.dart';
import '../../common/elder_page_scaffold.dart';

class AppDrawerScreen extends StatelessWidget {
  const AppDrawerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    void launchApp(String packageName) {
      context.read<AppProvider>().launchApp(packageName);
      Navigator.pop(context);
    }

    return ElderPageScaffold(
      title: S.of(context).btnAllApps,
      body: Consumer<AppProvider>(
        builder: (context, appService, _) {
          if (appService.isAppListLoaded && appService.allApps.isNotEmpty) {
            return AppDrawer(appService.allApps, launchApp);
          } else {
            return Flex(
              direction: Axis.vertical,
              children: const [LoadingWidget()],
            );
          }
        },
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  // Creates a vertical list of given apps and handles click events.
  const AppDrawer(this.allItems, this.itemOnClickAction, {super.key});

  final List<Item> allItems;
  final VoidStringFunction itemOnClickAction;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return ListView.builder(
      itemCount: allItems.length,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      itemBuilder: (context, position) {
        final app = allItems[position];
        final description = describeApp(s, app);
        return ListTile(
          leading: ItemIcon(app, size: 60),
          title: Text(app.name),
          subtitle: description == null ? null : Text(description),
          onTap: () => itemOnClickAction(app.id),
        );
      },
    );
  }
}
