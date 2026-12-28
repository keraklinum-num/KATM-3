import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../constants/strings.dart';
import '../providers/app_provider.dart';
import '../theme.dart';
import '../utils/formatters.dart';
import '../widgets/gauge_painter.dart';

class InfoScoreScreen extends StatefulWidget {
  const InfoScoreScreen({super.key});

  @override
  State<InfoScoreScreen> createState() => _InfoScoreScreenState();
}

class _InfoScoreScreenState extends State<InfoScoreScreen> {
  void _showInfoBottomSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 28),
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
            const SizedBox(height: 18),
            Row(
              children: [
                const Icon(
                  Icons.info_outline_rounded,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  AppStrings.infoSheetTitle,
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              AppStrings.infoSheetBody,
              style: Theme.of(ctx).textTheme.bodyMedium?.copyWith(
                    height: 1.5,
                    color: AppColors.textSecondary,
                  ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text(AppStrings.ok),
            ),
          ],
        ),
      ),
    );
  }

  void _onGetHistoryPressed() {
    context.go('/payment');
  }

  @override
  Widget build(BuildContext context) {
    final data = context.watch<AppProvider>().infoScore;
    if (data == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(title: const Text(AppStrings.infoScoreTitle)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        surfaceTintColor: Colors.white,
        elevation: 0,
        toolbarHeight: 72,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          AppStrings.infoScoreTitle,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: AppStrings.infoSheetTitle,
            icon: const Icon(Icons.info_outline_rounded),
            onPressed: _showInfoBottomSheet,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 14),
              child: Text(
                "Kredit balingiz haqida bilib oling va unga ta'sir "
                "qiluvchi omillarni tahlil qiling.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 21,
                  height: 1.28,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  ScoreGauge(
                    score: data.score,
                    maxScore: data.maxScore,
                    height: 230,
                    strokeWidth: 26,
                    scoreFontSize: 58,
                    bottomCaption: AppScoreBands.byScore(data.score).labelUpper,
                    animate: true,
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: AppScoreBands.all
                        .map(
                          (band) => Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 16,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: band.color,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                band.labelUpper,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // Umumlashtirilgan ma'lumotlar sarlavhasi
            const Text(
              AppStrings.infoSummaryTitle,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 28,
                height: 1.1,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),

            // Ma'lumotlar kartochkasi
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              child: Column(
                children: [
                  _SummaryRow(
                    label: AppStrings.infoApplications,
                    value: AppFormatters.formatInt(data.applicationsCount),
                  ),
                  const Divider(),
                  _SummaryRow(
                    label: AppStrings.infoContracts,
                    value: AppFormatters.formatInt(data.contractsCount),
                  ),
                  const Divider(),
                  _SummaryRow(
                    label: AppStrings.infoContingent,
                    value: AppFormatters.formatInt(data.contingentLiabilities),
                  ),
                  const Divider(),
                  _SummaryRow(
                    label: AppStrings.infoOverdueCount,
                    value: AppFormatters.formatInt(data.overdueCount),
                  ),
                  const Divider(),
                  _SummaryRow(
                    label: AppStrings.infoTotalDebt,
                    value: AppFormatters.formatAmount(data.totalDebtBalance),
                  ),
                  const Divider(),
                  _SummaryRow(
                    label: AppStrings.infoTotalOverdue,
                    value: AppFormatters.formatAmount(data.totalOverdueAmount),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Eng pastdagi to'liq enli to'q ko'k tugma
            SizedBox(
              width: double.infinity,
              height: 64,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: _onGetHistoryPressed,
                child: const Text(AppStrings.infoGetHistoryBtn),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
