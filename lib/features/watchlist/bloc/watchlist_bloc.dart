import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade/models/stock.dart';
import 'watchlist_event.dart';
import 'watchlist_state.dart';

/// BLoC for managing watchlist state and business logic
class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc() : super(const WatchlistInitialState()) {
    on<LoadWatchlistEvent>(_onLoadWatchlist);
    on<ReorderWatchlistEvent>(_onReorderWatchlist);
    on<DeleteStockEvent>(_onDeleteStock);
    on<UpdateWatchlistNameEvent>(_onUpdateWatchlistName);
  }

  /// Sample static data for initialization
  static final List<Stock> _sampleStocks = [
    const Stock(
      name: 'RELIANCE',
      type: 'NSE | EQ',
      price: 2945.50,
      change: 45.25,
    ),
    const Stock(
      name: 'HDFCBANK',
      type: 'NSE | EQ',
      price: 1523.75,
      change: -18.50,
    ),
    const Stock(
      name: 'ASIANPAINT',
      type: 'NSE | EQ',
      price: 3421.10,
      change: 32.60,
    ),
    const Stock(
      name: 'NIFTY IT',
      type: 'IDX',
      price: 41256.35,
      change: -125.45,
    ),
    const Stock(
      name: 'RELIANCE SEP 1880 CE',
      type: 'OPT',
      price: 78.50,
      change: 12.30,
    ),
    const Stock(
      name: 'RELIANCE SEP 1370 PE',
      type: 'OPT',
      price: 45.25,
      change: -8.75,
    ),
    const Stock(
      name: 'MRF',
      type: 'NSE | EQ',
      price: 110256.00,
      change: 892.50,
    ),
  ];

  /// Handles LoadWatchlistEvent
  /// Simulates loading watchlist data from repository
  Future<void> _onLoadWatchlist(
    LoadWatchlistEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    emit(const WatchlistLoadingState());

    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));

      emit(
        WatchlistLoadedState(
          stocks: List.from(_sampleStocks),
          watchlistName: 'Watchlist 1',
        ),
      );
    } catch (e) {
      emit(WatchlistErrorState(message: 'Failed to load watchlist: $e'));
    }
  }

  /// Handles ReorderWatchlistEvent
  /// Correctly handles index shifting when dragging down
  ///
  /// The logic:
  /// - When dragging an item DOWN (newIndex > oldIndex):
  ///   1. Remove item at oldIndex
  ///   2. Insert at (newIndex - 1) because removal shifts indices
  ///
  /// - When dragging an item UP (newIndex < oldIndex):
  ///   1. Remove item at oldIndex
  ///   2. Insert at newIndex directly
  Future<void> _onReorderWatchlist(
    ReorderWatchlistEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    if (state is! WatchlistLoadedState) return;

    final currentState = state as WatchlistLoadedState;
    final updatedStocks = List<Stock>.from(currentState.stocks);

    if (event.oldIndex < 0 ||
        event.oldIndex >= updatedStocks.length ||
        event.newIndex < 0 ||
        event.newIndex > updatedStocks.length) {
      return;
    }

    // Remove the item from old position
    final stock = updatedStocks.removeAt(event.oldIndex);

    // Calculate the correct insertion index
    // If we're moving down, the new index needs to be adjusted because we removed an item
    final insertIndex = event.newIndex > event.oldIndex
        ? event.newIndex - 1
        : event.newIndex;

    // Insert at the new position
    updatedStocks.insert(insertIndex, stock);

    emit(currentState.copyWith(stocks: updatedStocks));
  }

  /// Handles DeleteStockEvent
  /// Removes a stock at the specified index
  Future<void> _onDeleteStock(
    DeleteStockEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    if (state is! WatchlistLoadedState) return;

    final currentState = state as WatchlistLoadedState;
    final updatedStocks = List<Stock>.from(currentState.stocks);

    if (event.index < 0 || event.index >= updatedStocks.length) {
      return;
    }

    updatedStocks.removeAt(event.index);
    emit(currentState.copyWith(stocks: updatedStocks));
  }

  /// Handles UpdateWatchlistNameEvent
  /// Updates the watchlist name
  Future<void> _onUpdateWatchlistName(
    UpdateWatchlistNameEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    if (state is! WatchlistLoadedState) return;

    final currentState = state as WatchlistLoadedState;
    emit(currentState.copyWith(watchlistName: event.newName));
  }
}
