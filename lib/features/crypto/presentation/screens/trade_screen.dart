import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/dependencies/dependencies_injection.dart';
import '../../../forex/presentation/cubit/forex_cubit.dart';
import '../../data/model/Trade_model.dart';
import '../../domain/entities/trade_entity.dart';
import '../cubit/trade_cubit.dart';
import '../cubit/trade_state.dart';



class TradeScreen extends StatelessWidget {
  const TradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>  getIt<ForexCubit>()..startWatching(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Live BTC/USDT Trades')),
        body: BlocBuilder<TradeCubit, TradeState>(
          builder: (context, state) {
            if (state is TradeLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is TradeLoaded) {
              final TradeEntity trade = state.trade;
              return ListTile(
                title: Text('Price: ${trade.price}'),
                subtitle: Text('Quantity: ${trade.quantity}'),
                trailing: Icon(
                  trade.isBuyerMaker ? Icons.arrow_upward : Icons.arrow_downward,
                  color: trade.isBuyerMaker ? Colors.green : Colors.red,
                ),
              );
            } else if (state is TradeError) {
              return Center(child: Text('Error: ${state.message}'));
            } else {
              return const Center(child: Text('Waiting for data...'));
            }
          },
        ),
      ),
    );
  }
}