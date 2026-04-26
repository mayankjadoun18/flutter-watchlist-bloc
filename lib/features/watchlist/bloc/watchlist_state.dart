import 'package:equatable/equatable.dart';
import 'package:trade/models/stock.dart';

/// Base state class for Watchlist BLoC
abstract class WatchlistState extends Equatable {
  const WatchlistState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class WatchlistInitialState extends WatchlistState {
  const WatchlistInitialState();
}

/// Loading state
class WatchlistLoadingState extends WatchlistState {
  const WatchlistLoadingState();
}

/// Loaded state with watchlist data
class WatchlistLoadedState extends WatchlistState {
  final List<Stock> stocks;
  final String watchlistName;

  const WatchlistLoadedState({
    required this.stocks,
    required this.watchlistName,
  });

  /// Creates a copy of this state with optional fields replaced
  WatchlistLoadedState copyWith({List<Stock>? stocks, String? watchlistName}) {
    return WatchlistLoadedState(
      stocks: stocks ?? this.stocks,
      watchlistName: watchlistName ?? this.watchlistName,
    );
  }

  @override
  List<Object?> get props => [stocks, watchlistName];
}

/// Error state
class WatchlistErrorState extends WatchlistState {
  final String message;

  const WatchlistErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}
