import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'data/mock_data.dart';
import 'models/models.dart';
import 'screens/branches_screen.dart';
import 'screens/calculator_screen.dart';
import 'screens/credit_history_screen.dart';
import 'screens/home_screen.dart';
import 'screens/info_score_screen.dart';
import 'screens/more_screen.dart';
import 'screens/offers_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/service_detail_screen.dart';
import 'screens/services_screen.dart';
import 'widgets/main_shell.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _shellNavigatorKey =
    GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return MainShell(
          location: state.uri.path,
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: '/',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: HomeScreen(),
          ),
        ),
        GoRoute(
          path: '/payment',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: PaymentScreen(),
          ),
        ),
        GoRoute(
          path: '/services',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: ServicesScreen(),
          ),
        ),
        GoRoute(
          path: '/offers',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: OffersScreen(),
          ),
        ),
        GoRoute(
          path: '/more',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: MoreScreen(),
          ),
        ),
      ],
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: '/info-score',
      builder: (context, state) => const InfoScoreScreen(),
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: '/credit-history',
      builder: (context, state) => const CreditHistoryScreen(),
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: '/calculator',
      builder: (context, state) => const CalculatorScreen(),
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: '/branches',
      builder: (context, state) => const BranchesScreen(),
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: '/service-detail',
      builder: (context, state) {
        final extra = state.extra;
        final item =
            extra is ServiceItem ? extra : MockData.extraServices.first;
        return ServiceDetailScreen(item: item);
      },
    ),
  ],
);
