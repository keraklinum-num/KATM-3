import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/strings.dart';
import '../providers/app_provider.dart';
import '../theme.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final TextEditingController _amountController =
      TextEditingController(text: '17600.0');
  bool _hasCard = false;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _showAddCardSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          20,
          20,
          MediaQuery.of(ctx).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.divider,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              AppStrings.addCardTitle,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              AppStrings.addCardHint,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 16),
            const TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Karta raqami (demo)',
                hintText: AppStrings.addCardNumberHint,
                prefixIcon: Icon(Icons.credit_card_rounded),
              ),
            ),
            const SizedBox(height: 12),
            const TextField(
              keyboardType: TextInputType.datetime,
              decoration: InputDecoration(
                labelText: 'Amal qilish muddati',
                hintText: AppStrings.addCardExpiryHint,
                prefixIcon: Icon(Icons.calendar_today_outlined),
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: () {
                context.read<AppProvider>().addMockCard();
                setState(() => _hasCard = true);
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text(AppStrings.cardAddedSuccess)),
                );
              },
              child: const Text(AppStrings.addCard),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final amount = double.tryParse(_amountController.text) ?? 0;
    final canPay = _hasCard && amount > 0;

    return Container(
      color: Colors.white,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 28),
        children: [
          InkWell(
            onTap: _showAddCardSheet,
            borderRadius: BorderRadius.circular(28),
            child: Container(
              height: 176,
              decoration: BoxDecoration(
                color: const Color(0xFFFDFDFD),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: const Color(0xFF6D91A9),
                  width: 1.5,
                ),
              ),
              child: Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: Color(0xFF0B5CAD),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _hasCard ? Icons.credit_card_rounded : Icons.add,
                        color: Colors.white,
                        size: 25,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Text(
                      _hasCard ? '**** 0000' : "Karta qo‘shish",
                      style: const TextStyle(
                        color: Color(0xFF1D4F78),
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 46),
          const Text(
            'Summa',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 32,
              height: 1,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFFF7F7F7),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 28, vertical: 28),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 30),
          SizedBox(
            height: 68,
            child: ElevatedButton(
              onPressed: canPay
                  ? () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Demo to‘lov qabul qilindi'),
                        ),
                      );
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                disabledBackgroundColor: const Color(0xFFB9B9BC),
                disabledForegroundColor: Colors.white,
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                ),
              ),
              child: const Text(
                'To‘lash',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(height: 48),
          const Center(
            child: Text(
              'Yoki mustaqil xizmatdan foydalaning',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Row(
            children: [
              Expanded(
                child: _PaymentLogo(
                  label: 'CLICK',
                  color: Color(0xFF1897C8),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _PaymentLogo(
                  label: 'Payme',
                  color: Color(0xFF26CFC6),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _PaymentLogo(
                  label: 'xazna',
                  color: Color(0xFF1E7448),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PaymentLogo extends StatelessWidget {
  final String label;
  final Color color;

  const _PaymentLogo({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76,
      decoration: AppDecorations.card(radius: 20).copyWith(
        color: Colors.white,
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(
          color: label == 'Payme' ? AppColors.textPrimary : color,
          fontSize: 20,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}
