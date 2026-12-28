import 'package:flutter/material.dart';

enum LoanType { annuity, differential }

enum CreditStatus { active, closed, overdue }

enum ServiceCategory { report, history, extra }

class InfoScoreData {
  final int score;
  final int maxScore;
  final int applicationsCount;
  final int contractsCount;
  final int contingentLiabilities;
  final int overdueCount;
  final double totalDebtBalance;
  final double totalOverdueAmount;
  final String updatedAt;

  const InfoScoreData({
    required this.score,
    required this.maxScore,
    required this.applicationsCount,
    required this.contractsCount,
    required this.contingentLiabilities,
    required this.overdueCount,
    required this.totalDebtBalance,
    required this.totalOverdueAmount,
    required this.updatedAt,
  });
}

class CreditHistoryItem {
  final String id;
  final String organization;
  final String loanName;
  final double amount;
  final double remaining;
  final String period;
  final CreditStatus status;

  const CreditHistoryItem({
    required this.id,
    required this.organization,
    required this.loanName,
    required this.amount,
    required this.remaining,
    required this.period,
    required this.status,
  });
}

class LoanOffer {
  final String id;
  final String bankName;
  final String productName;
  final String rateRange;
  final String termRange;
  final String amountRange;
  final bool isOnline;
  final bool isCreditCard;
  final Color accentColor;

  const LoanOffer({
    required this.id,
    required this.bankName,
    required this.productName,
    required this.rateRange,
    required this.termRange,
    required this.amountRange,
    required this.isOnline,
    required this.isCreditCard,
    required this.accentColor,
  });
}

class PaymentCategory {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const PaymentCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}

class PaymentMonitoringItem {
  final String id;
  final String title;
  final String cardMask;
  final String date;
  final double amount;
  final bool isIncome;

  const PaymentMonitoringItem({
    required this.id,
    required this.title,
    required this.cardMask,
    required this.date,
    required this.amount,
    required this.isIncome,
  });
}

class ServiceItem {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final ServiceCategory category;
  final String? price;
  final List<String> details;
  final bool isFreezeToggle;
  final bool isDynamicsChart;
  final bool opensInfoScore;

  const ServiceItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.category,
    this.price,
    this.details = const [],
    this.isFreezeToggle = false,
    this.isDynamicsChart = false,
    this.opensInfoScore = false,
  });
}

class BranchItem {
  final String id;
  final String name;
  final String address;
  final String workHours;
  final String phone;

  const BranchItem({
    required this.id,
    required this.name,
    required this.address,
    required this.workHours,
    required this.phone,
  });
}

class ScorePoint {
  final String label;
  final int score;

  const ScorePoint({required this.label, required this.score});
}

class AmortizationRow {
  final int month;
  final double payment;
  final double principal;
  final double interest;
  final double balance;

  const AmortizationRow({
    required this.month,
    required this.payment,
    required this.principal,
    required this.interest,
    required this.balance,
  });
}
