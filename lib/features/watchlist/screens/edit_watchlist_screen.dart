import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade/features/watchlist/bloc/watchlist_bloc.dart';
import 'package:trade/features/watchlist/bloc/watchlist_event.dart';
import 'package:trade/features/watchlist/bloc/watchlist_state.dart';
import 'package:trade/features/watchlist/widgets/draggable_stock_tile.dart';

/// Edit watchlist screen with drag-and-drop reordering
class EditWatchlistScreen extends StatefulWidget {
  const EditWatchlistScreen({super.key});

  @override
  State<EditWatchlistScreen> createState() => _EditWatchlistScreenState();
}

class _EditWatchlistScreenState extends State<EditWatchlistScreen> {
  late TextEditingController _watchlistNameController;
  late FocusNode _watchlistNameFocus;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _watchlistNameFocus = FocusNode();
    final state = context.read<WatchlistBloc>().state;
    _watchlistNameController = TextEditingController(
      text: state is WatchlistLoadedState ? state.watchlistName : 'Watchlist 1',
    );
  }

  @override
  void dispose() {
    _watchlistNameController.dispose();
    _watchlistNameFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back, color: Colors.grey[700]),
        ),
        title: BlocBuilder<WatchlistBloc, WatchlistState>(
          builder: (context, state) {
            String title = 'Edit Watchlist';
            if (state is WatchlistLoadedState) {
              title = 'Edit ${state.watchlistName}';
            }
            return Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            );
          },
        ),
      ),
      body: BlocBuilder<WatchlistBloc, WatchlistState>(
        builder: (context, state) {
          if (state is WatchlistLoadedState) {
            return Column(
              children: [
                // Watchlist name editor
                _buildWatchlistNameEditor(state),
                // Divider
                Divider(height: 1, color: Colors.grey[300]),
                // Reorderable list
                Expanded(child: _buildReorderableList(state)),

                SafeArea(
                  top: false, // only protect bottom
                  child: _buildBottomButtons(context),
                ),
              ],
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  /// Saves the watchlist name and exits edit mode
  void _saveWatchlistName(String newName) {
    if (newName.trim().isNotEmpty) {
      context.read<WatchlistBloc>().add(
        UpdateWatchlistNameEvent(newName: newName.trim()),
      );
    }
    setState(() {
      _isEditing = false;
    });
    _watchlistNameFocus.unfocus();
  }

  /// Builds the watchlist name editor with edit icon
  Widget _buildWatchlistNameEditor(WatchlistLoadedState state) {
    // Update controller text when state changes (for external updates)
    _watchlistNameController.text = state.watchlistName;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: _isEditing
                ? TextField(
                    controller: _watchlistNameController,
                    focusNode: _watchlistNameFocus,
                    autofocus: true,
                    onSubmitted: _saveWatchlistName,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 12,
                      ),
                      hintText: 'Enter watchlist name',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: const BorderSide(color: Colors.blue),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: const BorderSide(color: Colors.blue),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: const BorderSide(
                          color: Colors.blue,
                          width: 2,
                        ),
                      ),
                    ),
                  )
                : Text(
                    state.watchlistName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: () {
              if (_isEditing) {
                _saveWatchlistName(_watchlistNameController.text);
              } else {
                setState(() {
                  _isEditing = true;
                });
              }
            },
            child: Icon(
              _isEditing ? Icons.check_circle : Icons.edit,
              color: Colors.blue,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the reorderable list with drag-and-drop
  Widget _buildReorderableList(WatchlistLoadedState state) {
    return ReorderableListView(
      onReorder: (oldIndex, newIndex) {
        // The ReorderableListView provides the new index as if the item
        // was already removed. We need to handle this correctly.
        context.read<WatchlistBloc>().add(
          ReorderWatchlistEvent(oldIndex: oldIndex, newIndex: newIndex),
        );
      },
      children: [
        for (int i = 0; i < state.stocks.length; i++)
          DraggableStockTile(
            // Use a stable, unique key for each item
            // Combining the stock properties ensures uniqueness
            key: ValueKey('${state.stocks[i].name}_${state.stocks[i].type}'),
            stock: state.stocks[i],
            index: i,
            onDelete: () {
              context.read<WatchlistBloc>().add(DeleteStockEvent(index: i));
            },
          ),
      ],
    );
  }

  /// Builds the bottom action buttons
  Widget _buildBottomButtons(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey[300]!, width: 1)),
      ),
      child: Column(
        children: [
          // Edit other watchlists button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                side: BorderSide(color: Colors.grey[400]!),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () {
                // TODO: Navigate to edit other watchlists
              },
              child: Text(
                'Edit other watchlists',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Save watchlist button (primary CTA)
          SafeArea(
            top: false, // only apply bottom safe area
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Watchlist saved successfully'),
                      duration: Duration(milliseconds: 1500),
                    ),
                  );
                  Navigator.pop(context);
                },
                child: const Text(
                  'Save Watchlist',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
