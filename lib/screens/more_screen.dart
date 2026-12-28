import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/strings.dart';
import '../theme.dart';
import '../widgets/list_row.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        ListRow(
          title: AppStrings.moreAddresses,
          subtitle: AppStrings.moreAddressesSubtitle,
          icon: Icons.location_on_outlined,
          iconColor: AppColors.primary,
          onTap: () => context.push('/branches'),
        ),
        const SizedBox(height: 12),
        ListRow(
          title: AppStrings.moreCalculator,
          subtitle: AppStrings.moreCalculatorSubtitle,
          icon: Icons.calculate_outlined,
          iconColor: AppColors.scoreExcellent,
          onTap: () => context.push('/calculator'),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: AppDecorations.card(radius: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.info_outline_rounded,
                    color: AppColors.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    AppStrings.moreAboutTitle,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                AppStrings.moreAboutSubtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 13,
                      height: 1.4,
                    ),
              ),
              const SizedBox(height: 6),
              const Text(
                AppStrings.appVersion,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
