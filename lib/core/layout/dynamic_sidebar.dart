import 'package:flutter/material.dart';
import 'sidebar_item.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RouteNotifier extends Notifier<String> {
  @override
  String build() => '/overview';
  void updateRoute(String newRoute) => state = newRoute;
}

final currentRouteProvider = NotifierProvider<RouteNotifier, String>(RouteNotifier.new);

class DynamicSidebar extends ConsumerWidget {
  const DynamicSidebar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentRoute = ref.watch(currentRouteProvider);

    return Material(
      color: Colors.blueGrey[900],
      child: SizedBox(
        width: 250,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(24.0),
              child: Text(
                'Super Admin Portal',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: dynamicSidebarConfig.length,
                itemBuilder: (context, index) {
                  final item = dynamicSidebarConfig[index];
                  final isSelected = currentRoute == item.route;

                  return ListTile(
                    leading: Icon(item.icon, color: item.isComingSoon ? Colors.grey : (isSelected ? Colors.blueAccent : Colors.white70)),
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.title,
                            style: TextStyle(
                              color: item.isComingSoon ? Colors.grey : (isSelected ? Colors.white : Colors.white70),
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ),
                        if (item.isComingSoon) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.grey[700],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              'قريبًا', // Coming Soon
                              style: TextStyle(color: Colors.white, fontSize: 10),
                            ),
                          )
                        ]
                      ],
                    ),
                    onTap: item.isComingSoon
                        ? null
                        : () {
                            ref.read(currentRouteProvider.notifier).updateRoute(item.route);
                          },
                    selected: isSelected,
                    selectedTileColor: Colors.blueGrey[800],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
