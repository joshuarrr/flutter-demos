import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'package:flutter_demos/core/constants/spacing.dart';
import 'package:flutter_demos/core/widgets/drops_back_button.dart';
import 'package:flutter_demos/demos/hello_demo/presentation/cubit/hello_cubit.dart';
import 'package:flutter_demos/demos/hello_demo/presentation/cubit/hello_state.dart';

/// Screen for the hello demo.
///
/// Provides [HelloCubit] via [BlocProvider] and reacts to state changes
/// with a Dart 3 exhaustive switch.
class HelloPage extends StatelessWidget {
  const HelloPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<HelloCubit>()..loadMessage(),
      child: Scaffold(
        appBar: AppBar(
          leading: const DropsBackButton(),
          title: const Text('Hello Demo'),
        ),
        body: BlocBuilder<HelloCubit, HelloState>(
          builder: (context, state) {
            return switch (state) {
              HelloInitial() => const SizedBox.shrink(),
              HelloLoading() => const Center(
                  child: CircularProgressIndicator(),
                ),
              HelloSuccess(:final message) => Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Text(
                      message.message,
                      style: Theme.of(context).textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              HelloError(:final failure) => Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Text(
                      failure.message,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Theme.of(context).colorScheme.error,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            };
          },
        ),
      ),
    );
  }
}
