import 'package:equatable/equatable.dart';

/// Base event class for Watchlist BLoC
abstract class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load the watchlist
class LoadWatchlistEvent extends WatchlistEvent {
  const LoadWatchlistEvent();
}

/// Event to reorder stocks in the watchlist
class ReorderWatchlistEvent extends WatchlistEvent {
  final int oldIndex;
  final int newIndex;

  const ReorderWatchlistEvent({required this.oldIndex, required this.newIndex});

  @override
  List<Object?> get props => [oldIndex, newIndex];
}

/// Event to delete a stock from the watchlist
class DeleteStockEvent extends WatchlistEvent {
  final int index;

  const DeleteStockEvent({required this.index});

  @override
  List<Object?> get props => [index];
}

/// Event to update the watchlist name
class UpdateWatchlistNameEvent extends WatchlistEvent {
  final String newName;

  const UpdateWatchlistNameEvent({required this.newName});

  @override
  List<Object?> get props => [newName];
}
