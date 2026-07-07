import 'package:flutter/material.dart';
import 'package:fooddelivery_driver_app/shared/widgets/app_bar.dart';

import '../../../../../core/widgets/search_bar.dart';

/// Full-screen deliveries view. Mirrors the bottom-sheet tabs on the
/// dashboard but with more breathing room and additional filters.
class DeliveriesPage extends StatelessWidget {
  const DeliveriesPage({super.key});

  static const _forYouDeliveries = [
    {'restaurant': 'McDonald\'s Rosebank', 'pickup': '0.8 km away', 'drop': 'Parktown North', 'pay': 'R 65', 'eta': '~12 min', 'items': '3 items'},
    {'restaurant': 'Steers Braamfontein', 'pickup': '1.4 km away', 'drop': 'Hillbrow', 'pay': 'R 48', 'eta': '~18 min', 'items': '2 items'},
    {'restaurant': 'Wiesenhof Greenside', 'pickup': '2.1 km away', 'drop': 'Linden', 'pay': 'R 110', 'eta': '~22 min', 'items': '5 items'},
    {'restaurant': 'Juicy Lucy Melville', 'pickup': '2.9 km away', 'drop': 'Auckland Park', 'pay': 'R 80', 'eta': '~25 min', 'items': '4 items'},
    {'restaurant': 'Kauai Illovo', 'pickup': '3.5 km away', 'drop': 'Houghton', 'pay': 'R 95', 'eta': '~28 min', 'items': '2 items'},
  ];

  static const _exploreDeliveries = [
    {'restaurant': 'Panarottis Cresta', 'pickup': '4.2 km away', 'drop': 'Northcliff', 'pay': 'R 130', 'eta': '~30 min', 'items': '6 items'},
    {'restaurant': 'Spur Clearwater', 'pickup': '6.8 km away', 'drop': 'Roodepoort', 'pay': 'R 145', 'eta': '~38 min', 'items': '4 items'},
    {'restaurant': 'Ocean Basket Fourways', 'pickup': '5.5 km away', 'drop': 'Dainfern', 'pay': 'R 160', 'eta': '~42 min', 'items': '7 items'},
    {'restaurant': 'Nando\'s Midrand', 'pickup': '8.1 km away', 'drop': 'Halfway House', 'pay': 'R 175', 'eta': '~45 min', 'items': '3 items'},
  ];

  @override
Widget build(BuildContext context) {
  return DefaultTabController(
    length: 2,
    child: Scaffold(
      appBar: const DriverAppBar(
        title:'Deliveries',
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: DriverSearchBar(
              hint: 'Search restaurants or areas...',
              onChanged: (_) {},
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: TabBar(
              tabs: [
                Tab(text: 'For You'),
                Tab(text: 'Explore'),
              ],
            ),
          ),

          const SizedBox(height: 8),

          Expanded(
            child: TabBarView(
              children: [
                _DeliveryList(deliveries: _forYouDeliveries),
                _DeliveryList(deliveries: _exploreDeliveries),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
}

class _DeliveryList extends StatelessWidget {
  const _DeliveryList({required this.deliveries});

  final List<Map<String, String>> deliveries;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      itemCount: deliveries.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final d = deliveries[i];
        return Container(
          decoration: BoxDecoration(
            color: cs.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: cs.primary.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(Icons.store_outlined, color: cs.primary, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          d['restaurant']!,
                          style: tt.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          d['items']!,
                          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    d['pay']!,
                    style: tt.titleMedium?.copyWith(
                      color: const Color(0xFF4ADE80),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  _infoChip(context, Icons.my_location_outlined, d['pickup']!),
                  const SizedBox(width: 8),
                  _infoChip(context, Icons.flag_outlined, d['drop']!),
                  const SizedBox(width: 8),
                  _infoChip(context, Icons.schedule_outlined, d['eta']!),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Details'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text(
                        'Accept Delivery',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _infoChip(BuildContext context, IconData icon, String label) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Flexible(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12, color: cs.onSurfaceVariant),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label,
                style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}