import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade/features/watchlist/bloc/watchlist_bloc.dart';
import 'package:trade/features/watchlist/bloc/watchlist_event.dart';
import 'package:trade/features/watchlist/bloc/watchlist_state.dart';
import 'package:trade/features/watchlist/screens/edit_watchlist_screen.dart';
import 'package:trade/features/watchlist/widgets/market_summary_row.dart';
import 'package:trade/features/watchlist/widgets/search_bar_widget.dart';
import 'package:trade/features/watchlist/widgets/stock_tile.dart';

/// Main watchlist screen
class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedBottomNavIndex = 0;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    // Load watchlist on screen init
    context.read<WatchlistBloc>().add(const LoadWatchlistEvent());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: BlocBuilder<WatchlistBloc, WatchlistState>(
        builder: (context, state) {
          if (state is WatchlistLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is WatchlistErrorState) {
            return Center(child: Text('Error: ${state.message}'));
          }

          if (state is WatchlistLoadedState) {
            return Column(
              children: [
                // Market summary
                const MarketSummaryRow(),
                // Divider
                Divider(height: 1, color: Colors.grey[300]),
                // Search bar
                SearchBarWidget(
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                ),
                // Tabs
                _buildTabBar(),
                // Sort button
                _buildSortButton(),
                // Stock list
                Expanded(child: _buildStockList(state)),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  /// Builds the app bar with watchlist title
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: const Text(
        'Watchlist',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: GestureDetector(
            onTap: () {
              // Read the BLoC using this screen's context (which has access to it)
              final bloc = context.read<WatchlistBloc>();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (routeContext) => BlocProvider.value(
                    value: bloc,
                    child: const EditWatchlistScreen(),
                  ),
                ),
              );
            },
            child: Icon(Icons.edit, color: Colors.grey[600]),
          ),
        ),
      ],
    );
  }

  /// Builds the tab bar with watchlist tabs
  Widget _buildTabBar() {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: _tabController,
        labelColor: Colors.black87,
        unselectedLabelColor: Colors.grey[600],
        indicatorColor: Colors.blue,
        indicatorWeight: 3,
        tabs: const [
          Tab(text: 'Watchlist 1'),
          Tab(text: 'Watchlist 5'),
          Tab(text: 'Watchlist 6'),
        ],
      ),
    );
  }

  /// Builds the sort button
  Widget _buildSortButton() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          TextButton.icon(
            onPressed: () {
              // TODO: Implement sort functionality
            },
            icon: Icon(Icons.sort, color: Colors.grey[600], size: 18),
            label: Text(
              'Sort by',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the stock list
  Widget _buildStockList(WatchlistLoadedState state) {
    // Filter stocks based on search query
    final filteredStocks = _searchQuery.isEmpty
        ? state.stocks
        : state.stocks
              .where(
                (stock) =>
                    stock.name.toLowerCase().contains(
                      _searchQuery.toLowerCase(),
                    ) ||
                    stock.type.toLowerCase().contains(
                      _searchQuery.toLowerCase(),
                    ),
              )
              .toList();

    if (filteredStocks.isEmpty) {
      return Center(
        child: Text(
          _searchQuery.isEmpty ? 'No stocks found' : 'No results found',
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
      );
    }

    return ListView.builder(
      itemCount: filteredStocks.length,
      itemBuilder: (context, index) {
        return StockTile(
          stock: filteredStocks[index],
          onTap: () {
            // TODO: Navigate to stock details screen
          },
        );
      },
    );
  }

  /// Builds the bottom navigation bar
  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
      currentIndex: _selectedBottomNavIndex,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey[600],
      elevation: 8,
      onTap: (index) {
        setState(() {
          _selectedBottomNavIndex = index;
        });
      },
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.bookmark),
          label: 'Watchlist',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.receipt_long, color: Colors.grey[600]),
          label: 'Orders',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.schedule, color: Colors.grey[600]),
          label: 'GTT',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.pie_chart, color: Colors.grey[600]),
          label: 'Portfolio',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_balance_wallet, color: Colors.grey[600]),
          label: 'Funds',
        ),
      ],
    );
  }
}
