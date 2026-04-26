import 'package:flutter/material.dart';

/// Market summary row widget displaying SENSEX and NIFTY BANK values
class MarketSummaryRow extends StatelessWidget {
  const MarketSummaryRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildMarketItem(
            label: 'SENSEX',
            value: '72,354.25',
            change: '+245.35',
            isPositive: true,
          ),
          Container(width: 1, height: 40, color: Colors.grey[300]),
          _buildMarketItem(
            label: 'NIFTY BANK',
            value: '47,821.50',
            change: '-189.45',
            isPositive: false,
          ),
        ],
      ),
    );
  }

  /// Builds individual market item with label, value, and change
  Widget _buildMarketItem({
    required String label,
    required String value,
    required String change,
    required bool isPositive,
  }) {
    final changeColor = isPositive
        ? const Color(0xFF00C853)
        : const Color(0xFFD50000);

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            change,
            style: TextStyle(
              fontSize: 12,
              color: changeColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
