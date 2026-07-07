import 'package:flutter/material.dart';
import 'package:fooddelivery_driver_app/shared/widgets/app_bar.dart';

/// Static Terms & Conditions screen. Update content before production
/// release with legally reviewed copy.
class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: const DriverAppBar(title:'Terms & Conditions'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
        children: [
          // Last updated
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: cs.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, size: 16, color: cs.onSurfaceVariant),
                const SizedBox(width: 8),
                Text(
                  'Last updated: 1 July 2026',
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          _section(
            context,
            '1. Agreement to Terms',
            'By registering as a driver on the FoodDelivery platform ("the Platform"), '
            'you agree to be bound by these Terms and Conditions ("Terms"). These Terms '
            'constitute a legally binding agreement between you ("Driver") and FoodDelivery '
            'Technologies (Pty) Ltd ("the Company"). If you do not agree to these Terms, '
            'you may not access or use the Platform.',
          ),

          _section(
            context,
            '2. Driver Eligibility',
            'To register as a Driver, you must:\n\n'
            '• Be at least 18 years of age.\n'
            '• Hold a valid South African driver\'s licence appropriate for the vehicle you intend to use.\n'
            '• Own or have lawful use of a roadworthy vehicle.\n'
            '• Hold valid vehicle insurance covering business use.\n'
            '• Provide a valid South African Identity Document or Passport.\n'
            '• Not have been convicted of any offence involving dishonesty, violence, or the unlawful use of a motor vehicle.',
          ),

          _section(
            context,
            '3. Independent Contractor Status',
            'You acknowledge and agree that:\n\n'
            '• You are an independent contractor and not an employee, agent, partner, or joint venturer of the Company.\n'
            '• You have the right to accept or decline any delivery request at your sole discretion.\n'
            '• The Company does not direct or control the manner in which you perform delivery services.\n'
            '• You are responsible for all taxes, levies, and contributions arising from your earnings, including income tax and VAT where applicable.\n'
            '• You are solely responsible for obtaining and maintaining all licences, permits, and insurance required by law.',
          ),

          _section(
            context,
            '4. Earnings and Payouts',
            'Earnings are calculated per delivery based on distance, demand, time of day, and applicable bonuses. '
            'The Company reserves the right to adjust the fee structure with 14 days\' written notice.\n\n'
            'Payouts are processed twice monthly on the 1st and 15th of each calendar month. '
            'You must provide valid South African bank account details to receive payment. '
            'The Company deducts a platform service fee of 10% from your gross earnings before payout. '
            'The Company is not responsible for delays caused by your bank or incorrect banking details.',
          ),

          _section(
            context,
            '5. Driver Conduct and Standards',
            'While using the Platform, you agree to:\n\n'
            '• Treat all customers, restaurant staff, and Company representatives with courtesy and professionalism.\n'
            '• Maintain personal hygiene and present a clean appearance while on duty.\n'
            '• Ensure all deliveries are handled with care and delivered within the estimated time.\n'
            '• Never open, tamper with, or consume any customer\'s order.\n'
            '• Comply with all applicable road traffic laws at all times.\n'
            '• Not drive under the influence of alcohol, drugs, or any substance that impairs your ability to drive safely.',
          ),

          _section(
            context,
            '6. Account Suspension and Termination',
            'The Company reserves the right to suspend or permanently terminate your account without prior notice if you:\n\n'
            '• Breach any provision of these Terms.\n'
            '• Receive a customer rating consistently below 3.5 stars.\n'
            '• Engage in fraudulent, abusive, or unlawful behaviour.\n'
            '• Misuse the Platform or attempt to circumvent its systems.\n\n'
            'You may terminate your account at any time by contacting Driver Support. '
            'Upon termination, any outstanding earnings will be processed at the next scheduled payout date.',
          ),

          _section(
            context,
            '7. Data Privacy',
            'The Company collects, stores, and processes your personal information in accordance with the '
            'Protection of Personal Information Act 4 of 2013 (POPIA). Your information is used solely to '
            'facilitate the delivery service and will not be sold to third parties. '
            'By accepting these Terms, you consent to the collection and use of your location data '
            'while the app is in use for the purpose of coordinating deliveries.',
          ),

          _section(
            context,
            '8. Limitation of Liability',
            'To the fullest extent permitted by law, the Company shall not be liable for any direct, indirect, '
            'incidental, special, or consequential damages arising from your use of the Platform, including but '
            'not limited to loss of income, vehicle damage, personal injury, or third-party claims. '
            'You indemnify and hold harmless the Company against any claims arising from your conduct while '
            'performing deliveries.',
          ),

          _section(
            context,
            '9. Changes to Terms',
            'The Company reserves the right to modify these Terms at any time. '
            'You will be notified of material changes via the app or email at least 14 days before they take effect. '
            'Continued use of the Platform after the effective date of any changes constitutes your acceptance of the revised Terms.',
          ),

          _section(
            context,
            '10. Governing Law',
            'These Terms are governed by the laws of the Republic of South Africa. '
            'Any disputes arising from or in connection with these Terms shall be subject to the exclusive jurisdiction '
            'of the South African courts.',
          ),

          const SizedBox(height: 16),

          // Contact block
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cs.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Questions?',
                  style: tt.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  'Contact Driver Support at support@fooddelivery.co.za or call 0800 123 456 (Mon–Fri, 08:00–18:00).',
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(BuildContext context, String heading, String body) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: tt.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            body,
            style: tt.bodyMedium?.copyWith(
              color: cs.onSurface,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}