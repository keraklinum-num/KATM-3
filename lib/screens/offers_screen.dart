import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/strings.dart';
import '../providers/app_provider.dart';
import '../widgets/offer_card.dart';
import '../widgets/segment_tabs.dart';

class OffersScreen extends StatefulWidget {
  const OffersScreen({super.key});

  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final offers =
        _selectedTab == 0 ? provider.cardOffers : provider.microLoanOffers;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        SegmentTabs(
          tabs: const [AppStrings.tabCreditCard, AppStrings.tabMicroLoan],
          selectedIndex: _selectedTab,
          onChanged: (idx) => setState(() => _selectedTab = idx),
        ),
        const SizedBox(height: 16),
        ...offers.map(
          (offer) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: OfferCard(
              offer: offer,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${offer.bankName} — ${offer.productName}: ${AppStrings.offerDemoMessage}',
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
