import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fooddelivery_driver_app/core/widgets/search_bar.dart';
import 'package:fooddelivery_driver_app/features/auth/data/models/user_model.dart';
import 'package:fooddelivery_driver_app/features/auth/logic/bloc/auth_bloc.dart';
import 'package:fooddelivery_driver_app/features/auth/logic/bloc/auth_event.dart';
import 'package:fooddelivery_driver_app/features/auth/logic/bloc/auth_state.dart';
import 'package:fooddelivery_driver_app/shared/widgets/app_bar.dart';
import 'package:fooddelivery_driver_app/shared/widgets/drawer.dart';
import 'package:go_router/go_router.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedPeriod = 0;

  static const _periodLabels = ['1 Month', '6 Months', '1 Year', 'Lifetime'];
  static const _periodEarnings = [
    'R 4,250',
    'R 23,800',
    'R 51,200',
    'R 128,400',
  ];

  static const _recentDeliveries = [
    {
      'id': 'FD-20479',
      'restaurant': 'Nando\'s Sandton',
      'address': 'Rivonia Rd',
      'pay': 'R 72',
      'time': '14:32',
      'status': 'Completed',
    },
    {
      'id': 'FD-20471',
      'restaurant': 'Vida e Caffè',
      'address': 'Mandela Square',
      'pay': 'R 55',
      'time': '12:10',
      'status': 'Completed',
    },
    {
      'id': 'FD-20465',
      'restaurant': 'Kauai',
      'address': 'Melrose Arch',
      'pay': 'R 90',
      'time': '09:45',
      'status': 'Completed',
    },
  ];

  static const _forYouDeliveries = [
    {
      'id': 'FD-20490',
      'restaurant': 'McDonald\'s Rosebank',
      'pickup': '0.8 km away',
      'drop': 'Parktown North',
      'pay': 'R 65',
      'eta': '~12 min',
    },
    {
      'id': 'FD-20491',
      'restaurant': 'Steers Braamfontein',
      'pickup': '1.4 km away',
      'drop': 'Hillbrow',
      'pay': 'R 48',
      'eta': '~18 min',
    },
    {
      'id': 'FD-20492',
      'restaurant': 'Wiesenhof Greenside',
      'pickup': '2.1 km away',
      'drop': 'Linden',
      'pay': 'R 110',
      'eta': '~22 min',
    },
    {
      'id': 'FD-20493',
      'restaurant': 'Juicy Lucy Melville',
      'pickup': '2.9 km away',
      'drop': 'Auckland Park',
      'pay': 'R 80',
      'eta': '~25 min',
    },
  ];

  static const _exploreDeliveries = [
    {
      'id': 'FD-20494',
      'restaurant': 'Panarottis Cresta',
      'pickup': '4.2 km away',
      'drop': 'Northcliff',
      'pay': 'R 130',
      'eta': '~30 min',
    },
    {
      'id': 'FD-20495',
      'restaurant': 'Spur Clearwater',
      'pickup': '6.8 km away',
      'drop': 'Roodepoort',
      'pay': 'R 145',
      'eta': '~38 min',
    },
    {
      'id': 'FD-20496',
      'restaurant': 'Ocean Basket Fourways',
      'pickup': '5.5 km away',
      'drop': 'Dainfern',
      'pay': 'R 160',
      'eta': '~42 min',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final user = state.maybeWhen(
          authenticated: (u) => u,
          orElse: () => null,
        );

        return DefaultTabController(
          length: 2,
          child: Scaffold(
            appBar: DriverAppBar(title: _greeting(), showDrawer: true),
            drawer: DriverDrawer(
              driverName: user?.fullName ?? '',
              driverEmail: user?.email ?? '',
              onLogout: () =>
                  context.read<AuthBloc>().add(const AuthLogoutRequested()),
            ),
            body: CustomScrollView(
              slivers: [
                // ── Main content ────────────────────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildStatusBadge(context, user),
                        const SizedBox(height: 4),
                        Text(
                          'Hello, ${user?.fullName.split(' ').first ?? 'Driver'} 👋',
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'You have 1 active job right now.',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                        ),
                        const SizedBox(height: 20),
                        DriverSearchBar(
                          hint: 'Search orders, restaurants...',
                          onChanged: (_) {},
                        ),
                        const SizedBox(height: 24),
                        _buildActiveJobCard(context),
                        const SizedBox(height: 20),
                        _buildEarningsCard(context),
                        const SizedBox(height: 20),
                        _buildHistoryPreview(context),
                        const SizedBox(height: 28),
                      ],
                    ),
                  ),
                ),

                // ── Deliveries header + tabs — pinned so they stay visible
                // ── while scrolling through the delivery list ───────────────
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _DeliveriesHeaderDelegate(
                    availableCount:
                        _forYouDeliveries.length + _exploreDeliveries.length,
                  ),
                ),

                // ── Delivery list — fills whatever screen remains so it ─────
                // ── feels like a full page once you scroll into it ──────────
                SliverFillRemaining(
                  child: TabBarView(
                    children: [
                      _buildDeliveryList(context, _forYouDeliveries),
                      _buildDeliveryList(context, _exploreDeliveries),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ─── Status badge ─────────────────────────────────────────────────────────

  Widget _buildStatusBadge(BuildContext context, UserModel? user) {
    final tt = Theme.of(context).textTheme;
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: const BoxDecoration(
            color: Color(0xFF4ADE80),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          user?.driverStatus.toUpperCase() ?? 'OFFLINE',
          style: tt.labelSmall?.copyWith(
            color: const Color(0xFF4ADE80),
            letterSpacing: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // ─── Active job card ──────────────────────────────────────────────────────

  Widget _buildActiveJobCard(BuildContext context) {
    final tt = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFFB923C).withOpacity(0.85),
            const Color(0xFFEF4444).withOpacity(0.75),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'ACTIVE JOB',
                    style: tt.labelSmall?.copyWith(
                      color: Colors.white,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Pickup',
                  style: tt.labelSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'The Burger Joint',
            style: tt.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                color: Colors.white70,
                size: 14,
              ),
              const SizedBox(width: 4),
              Text(
                '14 Sandton Drive, Sandton',
                style: tt.bodySmall?.copyWith(color: Colors.white70),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _jobStat(Icons.directions_bike_outlined, '3.2 km'),
              const SizedBox(width: 20),
              _jobStat(Icons.payments_outlined, 'R 85.00'),
              const SizedBox(width: 20),
              _jobStat(Icons.schedule_outlined, '~14 min'),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFFFB923C),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text(
                'Navigate to Pickup',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _jobStat(IconData icon, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 16),
        const SizedBox(width: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // ─── Earnings card ────────────────────────────────────────────────────────

  Widget _buildEarningsCard(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Earnings',
                style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              Tooltip(
                message:
                    'Open Money Portal — manage payouts,\ninvoices, and your balance.',
                triggerMode: TooltipTriggerMode.tap,
                child: GestureDetector(
                  onTap: () => context.push('/earnings'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4ADE80).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Text(
                          'Money Portal',
                          style: tt.labelSmall?.copyWith(
                            color: const Color(0xFF4ADE80),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 10,
                          color: Color(0xFF4ADE80),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: cs.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: List.generate(_periodLabels.length, (i) {
                final selected = _selectedPeriod == i;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedPeriod = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: selected ? cs.primary : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _periodLabels[i],
                        textAlign: TextAlign.center,
                        style: tt.labelSmall?.copyWith(
                          color: selected ? cs.onPrimary : cs.onSurfaceVariant,
                          fontWeight: selected
                              ? FontWeight.bold
                              : FontWeight.normal,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 16),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(
              _periodEarnings[_selectedPeriod],
              key: ValueKey(_selectedPeriod),
              style: tt.displaySmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF4ADE80),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${_periodLabels[_selectedPeriod]} total earnings',
            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _earningsStat(context, 'Deliveries', '48'),
              _earningsStat(context, 'Avg per job', 'R 88'),
              _earningsStat(context, 'Rating', '4.8 ⭐'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _earningsStat(BuildContext context, String label, String value) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ─── History preview ──────────────────────────────────────────────────────

  Widget _buildHistoryPreview(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Deliveries',
              style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () => context.push('/delivery-history'),
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: cs.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: _recentDeliveries.asMap().entries.map((entry) {
              final i = entry.key;
              final d = entry.value;
              return Column(
                children: [
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: cs.primary.withOpacity(0.1),
                      child: Icon(
                        Icons.delivery_dining,
                        color: cs.primary,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      d['restaurant']!,
                      style: tt.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      '${d['address']} · ${d['time']}',
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                    ),
                    trailing: Text(
                      d['pay']!,
                      style: tt.bodyMedium?.copyWith(
                        color: const Color(0xFF4ADE80),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (i < _recentDeliveries.length - 1)
                    Divider(
                      height: 1,
                      indent: 16,
                      endIndent: 16,
                      color: cs.outline.withOpacity(0.2),
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  // ─── Delivery list (used by TabBarView) ───────────────────────────────────

  Widget _buildDeliveryList(
    BuildContext context,
    List<Map<String, String>> deliveries,
  ) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      itemCount: deliveries.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, i) {
        final d = deliveries[i];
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
                  color: cs.primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.store_outlined, color: cs.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      d['restaurant']!,
                      style: tt.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${d['pickup']} · Drop: ${d['drop']}',
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      d['eta']!,
                      style: tt.labelSmall?.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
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
                    style: tt.titleSmall?.copyWith(
                      color: const Color(0xFF4ADE80),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    height: 30,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Accept',
                        style: TextStyle(fontSize: 12),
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

  // ─── Helpers ──────────────────────────────────────────────────────────────

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }
}

// ─── Pinned deliveries header delegate ────────────────────────────────────────

class _DeliveriesHeaderDelegate extends SliverPersistentHeaderDelegate {
  const _DeliveriesHeaderDelegate({required this.availableCount});

  final int availableCount;

  // title row (48) + TabBar (48)
  static const double _height = 96;

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  bool shouldRebuild(_DeliveriesHeaderDelegate old) =>
      old.availableCount != availableCount;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return ColoredBox(
      // Same surface color as the Scaffold body — no visible boundary
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
            child: Row(
              children: [
                Text(
                  'Deliveries',
                  style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: cs.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$availableCount available',
                    style: tt.labelSmall?.copyWith(
                      color: cs.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const TabBar(
            padding: EdgeInsets.symmetric(horizontal: 12),
            tabs: [
              Tab(text: 'For You'),
              Tab(text: 'Explore'),
            ],
          ),
        ],
      ),
    );
  }
}
