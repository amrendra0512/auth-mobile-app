import 'package:auto_route/auto_route.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/error_state_widget.dart';
import '../../../../core/widgets/shimmer_container.dart';
import 'bloc/home_bloc.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: BlocBuilder<HomeBloc, HomeState>(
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
                  .read<HomeBloc>()
                  .add(const HomeStarted()),
            );
          }
          if (state.isSuccess) {
            return const Center(child: Text('Loaded Home data'));
          }
          return Center(
            child: ElevatedButton(
              onPressed: () => context
                  .read<HomeBloc>()
                  .add(const HomeStarted()),
              child: const Text('Load'),
            ),
          );
        },
      ),
    );
  }
}
