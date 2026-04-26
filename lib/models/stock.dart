import 'package:equatable/equatable.dart';

/// Represents a stock in the watchlist
class Stock extends Equatable {
  final String name;
  final String type; // e.g., 'NSE', 'IDX', 'OPT'
  final double price;
  final double change; // can be positive or negative

  const Stock({
    required this.name,
    required this.type,
    required this.price,
    required this.change,
  });

  /// Returns true if the stock price changed positively
  bool get isPositiveChange => change >= 0;

  /// Returns the absolute change value
  double get absChange => change.abs();

  /// Creates a copy of this stock with optional fields replaced
  Stock copyWith({String? name, String? type, double? price, double? change}) {
    return Stock(
      name: name ?? this.name,
      type: type ?? this.type,
      price: price ?? this.price,
      change: change ?? this.change,
    );
  }

  @override
  List<Object?> get props => [name, type, price, change];
}
