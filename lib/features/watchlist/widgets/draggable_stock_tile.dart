import 'package:flutter/material.dart';
import 'package:trade/models/stock.dart';

/// Draggable stock tile for the edit watchlist screen
class DraggableStockTile extends StatelessWidget {
  final Stock stock;
  final VoidCallback? onDelete;
  final int index;

  const DraggableStockTile({
    super.key,
    required this.stock,
    required this.index,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey[200]!, width: 1)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          children: [
            // Drag handle icon
            Icon(Icons.drag_handle, color: Colors.grey[400], size: 20),
            const SizedBox(width: 16),
            // Stock info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stock.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    stock.type,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Delete button
            GestureDetector(
              onTap: onDelete,
              child: Icon(Icons.delete, color: Colors.grey[400], size: 20),
            ),
          ],
        ),
      ),
    );
  }
}
