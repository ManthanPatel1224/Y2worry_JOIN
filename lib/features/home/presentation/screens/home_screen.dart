import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/connectivity/network_guard.dart';
import '../../../../core/state/error_state.dart';

import '../providers/home_provider.dart';
import '../widgets/dashboard_content.dart';
import '../widgets/home_header.dart';
import '../widgets/shimmer/dashboard_shimmer.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardState = ref.watch(homeProvider);

    return Scaffold(
      body: Column(
        children: [
          const HomeHeader(),

          Expanded(
            child: NetworkGuard(
              child: dashboardState.when(
                loading: () => const DashboardShimmer(),

                error: (error, stackTrace) => ErrorState(
                  title: 'Something went wrong',
                  message: error.toString(),
                  onRetry: () async {
                    await ref.read(homeProvider.notifier).refresh();
                  },
                ),

                data: (dashboard) {
                  return RefreshIndicator(
                    onRefresh: () async {
                      await ref.read(homeProvider.notifier).refresh();
                    },
                    child: CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        SliverToBoxAdapter(
                          child: DashboardContent(dashboard: dashboard),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
