import 'package:flutter/material.dart';

enum DeliveryStatus {
  delivered,
  cancelled,
}

class DeliveryHistoryCard extends StatelessWidget {
  const DeliveryHistoryCard({
    super.key,
    required this.deliveryDate,
    required this.deliveryTime,
    required this.paymentAmount,
    required this.completionTime,
    required this.status,
  });

  final String deliveryDate;
  final String deliveryTime;
  final String paymentAmount;
  final String completionTime;
  final DeliveryStatus status;

  @override
  Widget build(BuildContext context) {
    final isDelivered = status == DeliveryStatus.delivered;

    return Card(
      elevation: 4,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [
                Icon(
                  Icons.local_shipping,
                  color: Theme.of(context).primaryColor,
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    "Delivery",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: isDelivered
                        ? Colors.green.shade100
                        : Colors.red.shade100,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    isDelivered ? "Delivered" : "Cancelled",
                    style: TextStyle(
                      color: isDelivered
                          ? Colors.green.shade800
                          : Colors.red.shade800,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const Divider(height: 28),

            _HistoryItem(
              icon: Icons.calendar_today,
              title: "Delivery Date",
              value: deliveryDate,
            ),

            const SizedBox(height: 12),

            _HistoryItem(
              icon: Icons.access_time,
              title: "Delivery Time",
              value: deliveryTime,
            ),

            const SizedBox(height: 12),

            _HistoryItem(
              icon: Icons.payments,
              title: "Payment",
              value: paymentAmount,
              valueColor: Colors.green,
            ),

            const SizedBox(height: 12),

            _HistoryItem(
              icon: Icons.timer_outlined,
              title: "Completion Time",
              value: completionTime,
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryItem extends StatelessWidget {
  const _HistoryItem({
    required this.icon,
    required this.title,
    required this.value,
    this.valueColor,
  });

  final IconData icon;
  final String title;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        CircleAvatar(
          radius: 18,
          backgroundColor: Colors.grey.shade200,
          child: Icon(
            icon,
            size: 18,
            color: Theme.of(context).primaryColor,
          ),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                title,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                value,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: valueColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}