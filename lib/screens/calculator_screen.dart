import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../constants/strings.dart';
import '../models/models.dart';
import '../theme.dart';
import '../utils/formatters.dart';
import '../widgets/segment_tabs.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController _amountController =
      TextEditingController(text: '20000000');
  final TextEditingController _rateController =
      TextEditingController(text: '24');
  final TextEditingController _monthsController =
      TextEditingController(text: '12');

  LoanType _loanType = LoanType.annuity;
  List<AmortizationRow> _schedule = const [];
  double _totalPayment = 0;
  double _overpayment = 0;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _calculate();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _rateController.dispose();
    _monthsController.dispose();
    super.dispose();
  }

  void _calculate() {
    final String rawAmount =
        _amountController.text.replaceAll(' ', '').replaceAll(',', '.');
    final String rawRate =
        _rateController.text.replaceAll(' ', '').replaceAll(',', '.');
    final String rawMonths = _monthsController.text.replaceAll(' ', '');

    final double? principal = double.tryParse(rawAmount);
    final double? annualRate = double.tryParse(rawRate);
    final int? months = int.tryParse(rawMonths);

    if (principal == null ||
        principal <= 0 ||
        annualRate == null ||
        annualRate < 0 ||
        months == null ||
        months <= 0 ||
        months > 360) {
      setState(() {
        _errorMessage = AppStrings.calcInvalidInput;
        _schedule = const [];
        _totalPayment = 0;
        _overpayment = 0;
      });
      return;
    }

    final double monthlyRate = annualRate / 12 / 100;
    final List<AmortizationRow> rows = [];
    double balance = principal;
    double total = 0;

    if (_loanType == LoanType.annuity) {
      final double monthlyPayment;
      if (monthlyRate == 0) {
        monthlyPayment = principal / months;
      } else {
        final double factor = math.pow(1 + monthlyRate, months).toDouble();
        monthlyPayment = principal * monthlyRate * factor / (factor - 1);
      }

      for (int m = 1; m <= months; m++) {
        final double interest = balance * monthlyRate;
        final double principalPart =
            m == months ? balance : (monthlyPayment - interest);
        final double payment =
            m == months ? (principalPart + interest) : monthlyPayment;
        balance = math.max(0.0, balance - principalPart);
        total += payment;
        rows.add(
          AmortizationRow(
            month: m,
            payment: payment,
            principal: principalPart,
            interest: interest,
            balance: balance,
          ),
        );
      }
    } else {
      final double fixedPrincipal = principal / months;
      for (int m = 1; m <= months; m++) {
        final double interest = balance * monthlyRate;
        final double principalPart = m == months ? balance : fixedPrincipal;
        final double payment = principalPart + interest;
        balance = math.max(0.0, balance - principalPart);
        total += payment;
        rows.add(
          AmortizationRow(
            month: m,
            payment: payment,
            principal: principalPart,
            interest: interest,
            balance: balance,
          ),
        );
      }
    }

    setState(() {
      _errorMessage = null;
      _schedule = rows;
      _totalPayment = total;
      _overpayment = math.max(0.0, total - principal);
    });
  }

  @override
  Widget build(BuildContext context) {
    final String monthlyLabel = _schedule.isEmpty
        ? '-'
        : _loanType == LoanType.annuity
            ? AppFormatters.formatSom(_schedule.first.payment)
            : '${AppFormatters.formatInt(_schedule.first.payment)} / '
                '${AppFormatters.formatSom(_schedule.last.payment)}';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text(AppStrings.calcTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kiritish formasi
            Container(
              padding: const EdgeInsets.all(18),
              decoration: AppDecorations.card(radius: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SegmentTabs(
                    tabs: const [
                      AppStrings.calcTypeAnnuity,
                      AppStrings.calcTypeDiff,
                    ],
                    selectedIndex: _loanType == LoanType.annuity ? 0 : 1,
                    onChanged: (idx) {
                      _loanType =
                          idx == 0 ? LoanType.annuity : LoanType.differential;
                      _calculate();
                    },
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: AppStrings.calcAmount,
                      prefixIcon: Icon(Icons.payments_outlined),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _rateController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: AppStrings.calcRate,
                            prefixIcon: Icon(Icons.percent_rounded),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _monthsController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: AppStrings.calcMonths,
                            prefixIcon: Icon(Icons.calendar_month_outlined),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _calculate,
                    child: const Text(AppStrings.calcButton),
                  ),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      _errorMessage!,
                      style: const TextStyle(
                        color: AppColors.scoreBad,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            if (_schedule.isNotEmpty) ...[
              const SizedBox(height: 16),

              // Natija kartochkasi
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: AppDecorations.card(radius: 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.calcResultTitle,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 14),
                    _ResultRow(
                      label: _loanType == LoanType.annuity
                          ? AppStrings.calcMonthlyPayment
                          : AppStrings.calcFirstLastPayment,
                      value: monthlyLabel,
                      highlight: true,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Divider(),
                    ),
                    _ResultRow(
                      label: AppStrings.calcTotalPayment,
                      value: AppFormatters.formatSom(_totalPayment),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Divider(),
                    ),
                    _ResultRow(
                      label: AppStrings.calcOverpayment,
                      value: AppFormatters.formatSom(_overpayment),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Oy-oy jadval
              Text(
                AppStrings.calcScheduleTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                decoration: AppDecorations.card(radius: 20),
                clipBehavior: Clip.antiAlias,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        color: AppColors.inputFill,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        child: const Row(
                          children: [
                            _TableCell(
                              text: AppStrings.calcColMonth,
                              width: 44,
                              isHeader: true,
                              alignRight: false,
                            ),
                            _TableCell(
                              text: AppStrings.calcColPayment,
                              width: 108,
                              isHeader: true,
                            ),
                            _TableCell(
                              text: AppStrings.calcColPrincipal,
                              width: 108,
                              isHeader: true,
                            ),
                            _TableCell(
                              text: AppStrings.calcColInterest,
                              width: 96,
                              isHeader: true,
                            ),
                            _TableCell(
                              text: AppStrings.calcColBalance,
                              width: 112,
                              isHeader: true,
                            ),
                          ],
                        ),
                      ),
                      ...List.generate(_schedule.length, (index) {
                        final row = _schedule[index];
                        return Container(
                          decoration: BoxDecoration(
                            color: index.isOdd
                                ? AppColors.background.withAlpha(110)
                                : AppColors.card,
                            border: const Border(
                              top: BorderSide(color: AppColors.divider),
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 11,
                          ),
                          child: Row(
                            children: [
                              _TableCell(
                                text: '${row.month}',
                                width: 44,
                                alignRight: false,
                              ),
                              _TableCell(
                                text: AppFormatters.formatInt(row.payment),
                                width: 108,
                              ),
                              _TableCell(
                                text: AppFormatters.formatInt(row.principal),
                                width: 108,
                              ),
                              _TableCell(
                                text: AppFormatters.formatInt(row.interest),
                                width: 96,
                              ),
                              _TableCell(
                                text: AppFormatters.formatInt(row.balance),
                                width: 112,
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TableCell extends StatelessWidget {
  final String text;
  final double width;
  final bool isHeader;
  final bool alignRight;

  const _TableCell({
    required this.text,
    required this.width,
    this.isHeader = false,
    this.alignRight = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Text(
        text,
        textAlign: alignRight ? TextAlign.right : TextAlign.left,
        style: TextStyle(
          fontSize: isHeader ? 12 : 12.5,
          fontWeight: isHeader ? FontWeight.w700 : FontWeight.w500,
          color: isHeader ? AppColors.textSecondary : AppColors.textPrimary,
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _ResultRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: highlight ? 16 : 15,
              fontWeight: FontWeight.w700,
              color: highlight ? AppColors.primary : AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
