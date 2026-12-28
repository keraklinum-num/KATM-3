import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../constants/strings.dart';
import '../providers/app_provider.dart';
import '../theme.dart';
import '../utils/formatters.dart';
import '../widgets/gauge_painter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final scoreData = provider.infoScore;
    final int score = scoreData?.score ?? 393;
    final int maxScore = scoreData?.maxScore ?? 500;
    final band = AppScoreBands.byScore(score);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 92),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF4481C3),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: Colors.white.withAlpha(120),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF083C76).withAlpha(50),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(28),
              child: InkWell(
                borderRadius: BorderRadius.circular(28),
                onTap: () => context.push('/info-score'),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 18),
                  child: Column(
                    children: [
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppStrings.homeScoreTitle,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            height: 1.05,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppStrings.homeScoreSubtitle,
                          style: TextStyle(
                            color: Colors.white.withAlpha(230),
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ScoreGauge(
                        score: score,
                        maxScore: maxScore,
                        height: 215,
                        strokeWidth: 24,
                        scoreFontSize: 52,
                        bottomCaption: band.labelTitle.toUpperCase(),
                      ),
                      const SizedBox(height: 8),
                      const _ScoreLegend(),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (scoreData != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
              decoration: AppDecorations.card(radius: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Umumlashtirilgan ma\'lumotlar',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _HomeSummaryRow(
                    label: 'Arizalar soni',
                    value: AppFormatters.formatInt(
                      scoreData.applicationsCount,
                    ),
                  ),
                  _HomeSummaryRow(
                    label: 'Shartnomalar soni',
                    value: AppFormatters.formatInt(scoreData.contractsCount),
                  ),
                  _HomeSummaryRow(
                    label: 'Shartli majburiyatlar',
                    value: AppFormatters.formatInt(
                        scoreData.contingentLiabilities),
                  ),
                  _HomeSummaryRow(
                    label: 'Muddati o\'tgan to\'lovlar soni',
                    value: AppFormatters.formatInt(scoreData.overdueCount),
                  ),
                  _HomeSummaryRow(
                    label: 'Umumiy qarz qoldig\'i',
                    value:
                        AppFormatters.formatAmount(scoreData.totalDebtBalance),
                  ),
                  _HomeSummaryRow(
                    label: 'Umumiy muddati o\'tgan summa',
                    value: AppFormatters.formatAmount(
                        scoreData.totalOverdueAmount),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 16),
          SizedBox(
            height: 72,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => context.go('/payment'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4A86C7),
                foregroundColor: Colors.white,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                ),
              ),
              child: const Text(
                'Kredit tarixini olish',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            height: 210,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(34)),
            ),
            padding: const EdgeInsets.fromLTRB(18, 20, 18, 14),
            child: Row(
              children: [
                Expanded(
                  flex: 7,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFB900),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          '50 000 000 UZS',
                          style: TextStyle(
                            color: Color(0xFF17233C),
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        '100% qaytarib berish kafolati',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Spacer(),
                      const Text(
                        'Pul har doim kerak paytda',
                        style: TextStyle(
                          color: Color(0xFF9C1458),
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 5,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFFEEF7FF), Color(0xFFD7E8F8)],
                      ),
                    ),
                    child: const Icon(
                      Icons.credit_card_rounded,
                      size: 86,
                      color: Color(0xFF2375BE),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeSummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _HomeSummaryRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.divider),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreLegend extends StatelessWidget {
  const _ScoreLegend();

  @override
  Widget build(BuildContext context) {
    final items = <(Color, String)>[
      (AppColors.scoreBad, 'YOMON'),
      (AppColors.scoreFair, 'QONIQARLI'),
      (AppColors.scoreAverage, "O'RTACHA"),
      (AppColors.scoreGood, 'YAXSHI'),
      (AppColors.scoreExcellent, "A'LO"),
    ];

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 18,
      runSpacing: 8,
      children: [
        for (final item in items)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 24,
                height: 18,
                decoration: BoxDecoration(
                  color: item.$1,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(width: 7),
              Text(
                item.$2,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
