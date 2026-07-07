import 'package:flutter/material.dart';
import 'package:fooddelivery_driver_app/shared/widgets/app_bar.dart';

/// Money management portal. Shows balance, payout history, bank details,
/// and quick actions. All figures are stub data until the backend is live.
class EarningsPage extends StatefulWidget {
  const EarningsPage({super.key});

  @override
  State<EarningsPage> createState() => _EarningsPageState();
}

class _EarningsPageState extends State<EarningsPage> {
  int _selectedPeriod = 0;
  static const _periodLabels = ['1 Month', '6 Months', '1 Year', 'Lifetime'];
  static const _periodEarnings = ['R 4,250', 'R 23,800', 'R 51,200', 'R 128,400'];
  static const _periodDeliveries = ['48', '264', '581', '1,452'];
  static const _periodAvg = ['R 88', 'R 90', 'R 88', 'R 88'];

  static const _payoutHistory = [
    {'date': '1 Jul 2026', 'amount': 'R 2,100', 'status': 'Paid', 'ref': 'PAY-00192'},
    {'date': '15 Jun 2026', 'amount': 'R 2,150', 'status': 'Paid', 'ref': 'PAY-00181'},
    {'date': '1 Jun 2026', 'amount': 'R 1,980', 'status': 'Paid', 'ref': 'PAY-00174'},
    {'date': '15 May 2026', 'amount': 'R 2,210', 'status': 'Paid', 'ref': 'PAY-00163'},
    {'date': '1 May 2026', 'amount': 'R 1,760', 'status': 'Paid', 'ref': 'PAY-00155'},
  ];

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: const DriverAppBar(title: 'Money Portal'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Balance hero card
            _buildBalanceCard(context),
            const SizedBox(height: 20),

            // Quick actions
            _buildQuickActions(context),
            const SizedBox(height: 24),

            // Earnings breakdown
            Text('Earnings Breakdown', style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildEarningsBreakdown(context),
            const SizedBox(height: 24),

            // Bank account
            Text('Payout Account', style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildBankCard(context),
            const SizedBox(height: 24),

            // Payout history
            Text('Payout History', style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildPayoutHistory(context),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ─── Balance Hero ─────────────────────────────────────────────────────────

  Widget _buildBalanceCard(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F4C35), Color(0xFF1A6B4A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Available Balance',
                style: tt.labelMedium?.copyWith(color: Colors.white70),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Pays out 15th & 1st',
                  style: tt.labelSmall?.copyWith(color: Colors.white70),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'R 2,125.00',
            style: tt.displayMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Next payout: 15 Jul 2026',
            style: tt.bodySmall?.copyWith(color: const Color(0xFF4ADE80)),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _balanceStat('This week', 'R 680'),
              _balanceStat('Pending', 'R 1,445'),
              _balanceStat('On hold', 'R 0'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _balanceStat(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.white60, fontSize: 11)),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Quick Actions ────────────────────────────────────────────────────────

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      children: [
        _quickAction(context, Icons.account_balance_outlined, 'Withdraw', const Color(0xFF38BDF8)),
        const SizedBox(width: 12),
        _quickAction(context, Icons.receipt_long_outlined, 'Invoice', const Color(0xFFFB923C)),
        const SizedBox(width: 12),
        _quickAction(context, Icons.bar_chart_outlined, 'Report', const Color(0xFFA78BFA)),
        const SizedBox(width: 12),
        _quickAction(context, Icons.help_outline, 'Support', const Color(0xFF4ADE80)),
      ],
    );
  }

  Widget _quickAction(BuildContext context, IconData icon, String label, Color color) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Expanded(
      child: GestureDetector(
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 6),
              Text(
                label,
                style: tt.labelSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Earnings Breakdown ───────────────────────────────────────────────────

  Widget _buildEarningsBreakdown(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Period selector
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
                          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 20),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: Column(
              key: ValueKey(_selectedPeriod),
              children: [
                Text(
                  _periodEarnings[_selectedPeriod],
                  style: tt.displaySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF4ADE80),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_periodLabels[_selectedPeriod]} total',
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 12),
          _breakdownRow(context, 'Total Deliveries', _periodDeliveries[_selectedPeriod]),
          const SizedBox(height: 10),
          _breakdownRow(context, 'Average per Delivery', _periodAvg[_selectedPeriod]),
          const SizedBox(height: 10),
          _breakdownRow(context, 'Tips Earned', 'R 320'),
          const SizedBox(height: 10),
          _breakdownRow(context, 'Bonuses', 'R 150'),
          const SizedBox(height: 10),
          _breakdownRow(context, 'Platform Fee (10%)', '− R ${_deductFee(_selectedPeriod)}', isDeduction: true),
        ],
      ),
    );
  }

  String _deductFee(int period) {
    final amounts = ['425', '2,380', '5,120', '12,840'];
    return amounts[period];
  }

  Widget _breakdownRow(BuildContext context, String label, String value, {bool isDeduction = false}) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
        Text(
          value,
          style: tt.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: isDeduction ? Theme.of(context).colorScheme.error : null,
          ),
        ),
      ],
    );
  }

  // ─── Bank Account ─────────────────────────────────────────────────────────

  Widget _buildBankCard(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFF38BDF8).withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.account_balance_outlined, color: Color(0xFF38BDF8)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('FNB Cheque Account', style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text('•••• •••• 4821', style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              ],
            ),
          ),
          TextButton(onPressed: () {}, child: const Text('Change')),
        ],
      ),
    );
  }

  // ─── Payout History ───────────────────────────────────────────────────────

  Widget _buildPayoutHistory(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: _payoutHistory.asMap().entries.map((entry) {
          final i = entry.key;
          final p = entry.value;
          return Column(
            children: [
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4ADE80).withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check_circle_outline, color: Color(0xFF4ADE80), size: 20),
                ),
                title: Text(
                  p['amount']!,
                  style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  '${p['date']} · ${p['ref']}',
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF4ADE80).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    p['status']!,
                    style: tt.labelSmall?.copyWith(
                      color: const Color(0xFF4ADE80),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              if (i < _payoutHistory.length - 1)
                Divider(height: 1, indent: 16, endIndent: 16, color: cs.outline.withOpacity(0.2)),
            ],
          );
        }).toList(),
      ),
    );
  }
}