// lib/features/forex/presentation/pages/forex_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/dependencies/dependencies_injection.dart';
import '../cubit/forex_cubit.dart';
import '../cubit/forex_state.dart';

class ForexPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ForexCubit>()..startWatching(),
      child: Scaffold(
        appBar: AppBar(title: Text('EUR/USD')),
        body: Center(
          child: BlocBuilder<ForexCubit, ForexState>(
            buildWhen: (previous, current) => current is ForexPriceUpdated,
            builder: (context, state) {
              if (state is ForexInitial) {
                return CircularProgressIndicator();
              }
              if (state is ForexError) {
                return Text('خطأ: ${state.message}');
              }
              if (state is ForexPriceUpdated) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.price.pair,
                      style: TextStyle(fontSize: 18),
                    ),
                    Text(
                      state.price.price.toStringAsFixed(4),
                      style: TextStyle(fontSize: 36),
                    ),
                  ],
                );
              }
              return SizedBox();
            },
          ),
        ),
      ),
    );
  }
}