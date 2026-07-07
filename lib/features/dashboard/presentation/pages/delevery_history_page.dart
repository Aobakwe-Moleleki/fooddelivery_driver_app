import 'package:flutter/material.dart';
import 'package:fooddelivery_driver_app/shared/widgets/app_bar.dart';

/// Full delivery history with status filters and per-delivery details.
class DeliveryHistoryPage extends StatefulWidget {
  const DeliveryHistoryPage({super.key});

  @override
  State<DeliveryHistoryPage> createState() => _DeliveryHistoryPageState();
}

class _DeliveryHistoryPageState extends State<DeliveryHistoryPage> {
  int _filterIndex = 0;
  static const _filters = ['All', 'Completed', 'Cancelled'];

  static const _allDeliveries = [
    {'id': 'FD-20479', 'restaurant': 'Nando\'s Sandton', 'address': 'Rivonia Rd, Sandton', 'pay': 'R 72', 'time': '14:32', 'date': 'Today', 'distance': '2.4 km', 'status': 'Completed'},
    {'id': 'FD-20471', 'restaurant': 'Vida e Caffè', 'address': 'Mandela Square, Sandton', 'pay': 'R 55', 'time': '12:10', 'date': 'Today', 'distance': '1.8 km', 'status': 'Completed'},
    {'id': 'FD-20465', 'restaurant': 'Kauai Illovo', 'address': 'Melrose Arch', 'pay': 'R 90', 'time': '09:45', 'date': 'Today', 'distance': '3.1 km', 'status': 'Completed'},
    {'id': 'FD-20460', 'restaurant': 'Steers Newtown', 'address': 'Braamfontein', 'pay': 'R 0', 'time': '16:22', 'date': 'Yesterday', 'distance': '0 km', 'status': 'Cancelled'},
    {'id': 'FD-20454', 'restaurant': 'McDonald\'s Hyde Park', 'address': 'Hyde Park Corner', 'pay': 'R 88', 'time': '13:05', 'date': 'Yesterday', 'distance': '4.2 km', 'status': 'Completed'},
    {'id': 'FD-20448', 'restaurant': 'Wiesenhof Greenside', 'address': 'Greenside', 'pay': 'R 110', 'time': '11:30', 'date': 'Yesterday', 'distance': '2.9 km', 'status': 'Completed'},
    {'id': 'FD-20441', 'restaurant': 'Ocean Basket Fourways', 'address': 'Fourways Mall', 'pay': 'R 160', 'time': '18:45', 'date': '5 Jul', 'distance': '6.1 km', 'status': 'Completed'},
    {'id': 'FD-20436', 'restaurant': 'Panarottis Cresta', 'address': 'Cresta Shopping Centre', 'pay': 'R 130', 'time': '17:10', 'date': '5 Jul', 'distance': '5.3 km', 'status': 'Completed'},
    {'id': 'FD-20429', 'restaurant': 'Spur Clearwater', 'address': 'Clearwater Mall', 'pay': 'R 0', 'time': '14:55', 'date': '5 Jul', 'distance': '0 km', 'status': 'Cancelled'},
    {'id': 'FD-20421', 'restaurant': 'Juicy Lucy Melville', 'address': 'Melville 7th St', 'pay': 'R 80', 'time': '12:00', 'date': '4 Jul', 'distance': '3.6 km', 'status': 'Completed'},
  ];

  List<Map<String, String>> get _filtered {
    if (_filterIndex == 0) return _allDeliveries;
    final status = _filters[_filterIndex];
    return _allDeliveries.where((d) => d['status'] == status).toList();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar:const  DriverAppBar(title: 'Delivery History'),
      body: Column(
        children: [
          // Summary banner
          Container(
            margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cs.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _summaryItem(context, '1,452', 'Total'),
                _divider(),
                _summaryItem(context, '1,391', 'Completed'),
                _divider(),
                _summaryItem(context, '61', 'Cancelled'),
                _divider(),
                _summaryItem(context, '95.8%', 'Rate'),
              ],
            ),
          ),

          // Filter chips
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: List.generate(_filters.length, (i) {
                final selected = _filterIndex == i;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(_filters[i]),
                    selected: selected,
                    onSelected: (_) => setState(() => _filterIndex = i),
                  ),
                );
              }),
            ),
          ),

          // List
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              itemCount: _filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final d = _filtered[i];
                final isCompleted = d['status'] == 'Completed';
                final color = isCompleted ? const Color(0xFF4ADE80) : cs.error;

                return Container(
                  decoration: BoxDecoration(
                    color: cs.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          isCompleted ? Icons.check_circle_outline : Icons.cancel_outlined,
                          color: color,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              d['restaurant']!,
                              style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${d['address']}',
                              style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${d['date']} · ${d['time']} · ${d['distance']}',
                              style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            d['pay']!,
                            style: tt.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isCompleted ? const Color(0xFF4ADE80) : cs.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              d['status']!,
                              style: tt.labelSmall?.copyWith(
                                color: color,
                                fontWeight: FontWeight.w600,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryItem(BuildContext context, String value, String label) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Column(
      children: [
        Text(value, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        Text(label, style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
      ],
    );
  }

  Widget _divider() => Container(width: 1, height: 30, color: Colors.grey.withOpacity(0.2));
}