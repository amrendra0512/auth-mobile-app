import 'package:auto_route/auto_route.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/error_state_widget.dart';
import '../../../../core/widgets/shimmer_container.dart';
import 'bloc/dashboard_bloc.dart';

@RoutePage()
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(
              child: ShimmerContainer(height: 100, width: 100),
            );
          }
          if (state.failure != null) {
            return ErrorStateWidget(
              message: state.failure!.message,
              onRetry: () => context
                  .read<DashboardBloc>()
                  .add(const DashboardStarted()),
            );
          }
          if (state.isSuccess) {
            return const Center(child: Text('Loaded Dashboard data'));
          }
          return Center(
            child: ElevatedButton(
              onPressed: () => context
                  .read<DashboardBloc>()
                  .add(const DashboardStarted()),
              child: const Text('Load'),
            ),
          );
        },
      ),
    );
  }
}
