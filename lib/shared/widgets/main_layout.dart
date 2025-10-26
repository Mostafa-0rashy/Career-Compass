import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainLayout extends StatefulWidget {
  final Widget child;

  const MainLayout({
    super.key,
    required this.child,
  });

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout>
    with WidgetsBindingObserver, TickerProviderStateMixin {
 
  bool _isSidebarOpen = true;

  
  bool _isMobileLayout = false;

  bool _isMounted = true;

  /// Focus node for managing focus state properly
  late FocusNode _focusNode;

  /// Scaffold key for drawer control
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  /// Constants for layout dimensions and breakpoints.
  static const double _kDesktopSidebarExpandedWidth = 200.0;
  static const double _kDesktopSidebarCollapsedWidth = 72.0;
  static const double _kMobileBreakpoint = 600.0;

  /// A list of navigation destinations, including their routes, icons, and labels.
  final List<Map<String, dynamic>> _navigationDestinations = const [
    {
      'route': '/dashboard',
      'icon': Icons.dashboard_outlined,
      'selectedIcon': Icons.dashboard,
      'label': 'Dashboard'
    },
    {
      'route': '/assessment',
      'icon': Icons.quiz_outlined,
      'selectedIcon': Icons.quiz,
      'label': 'Assessment'
    },
    {
      'route': '/jobs',
      'icon': Icons.explore_outlined,
      'selectedIcon': Icons.explore,
      'label': 'Jobs'
    },
    {
      'route': '/all-courses',
      'icon': Icons.library_books_outlined,
      'selectedIcon': Icons.library_books,
      'label': 'Courses'
    },
    {
      'route': '/potential-jobs',
      'icon': Icons.psychology_outlined,
      'selectedIcon': Icons.psychology,
      'label': 'Opportunities'
    },
    {
      'route': '/profile',
      'icon': Icons.person_outlined,
      'selectedIcon': Icons.person,
      'label': 'Profile'
    },
  ];

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    WidgetsBinding.instance.addObserver(this);

    // Initialize layout state after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_isMounted) {
        _updateLayoutState();
      }
    });
  }

  @override
  void dispose() {
    _isMounted = false;
    WidgetsBinding.instance.removeObserver(this);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    // Handle screen size changes with a slight delay to avoid rapid rebuilds
    if (_isMounted) {
      Future.delayed(const Duration(milliseconds: 100), () {
        if (_isMounted) {
          _updateLayoutState();
        }
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Update the layout state when dependencies change
    if (_isMounted) {
      _updateLayoutState();
    }
  }

  /// Updates the layout state based on screen width with proper guards
  void _updateLayoutState() {
    if (!_isMounted || !mounted) return;

    final screenWidth = MediaQuery.of(context).size.width;
    final newIsMobileLayout = screenWidth < _kMobileBreakpoint;

    // Only update state if there's a change to avoid unnecessary rebuilds
    if (_isMobileLayout != newIsMobileLayout) {
      if (mounted) {
        setState(() {
          _isMobileLayout = newIsMobileLayout;
          // When switching to mobile, ensure the sidebar is initially closed
          // When switching to desktop, ensure the sidebar is initially open
          _isSidebarOpen = !newIsMobileLayout;
        });
      }
    }
  }

  /// Safe setState wrapper that checks if widget is still mounted
  void _safeSetState(VoidCallback fn) {
    if (_isMounted && mounted) {
      setState(fn);
    }
  }

  /// Determines the currently selected index based on current route
  int _getSelectedIndex(String currentLocation) {
    for (int i = 0; i < _navigationDestinations.length; i++) {
      if (_navigationDestinations[i]['route'] == currentLocation) {
        return i;
      }
    }
    return 0; // Default to Dashboard if route not found
  }

  /// Handles navigation with proper focus management
  void _onDestinationSelected(BuildContext context, int index) {
    if (!_isMounted) return;

    // Unfocus any currently focused widget to prevent focus issues
    FocusScope.of(context).unfocus();

    // Navigate to the selected route
    context.go(_navigationDestinations[index]['route']);

    // Handle mobile drawer closing
    if (_isMobileLayout && _scaffoldKey.currentState?.isDrawerOpen == true) {
      Navigator.of(context).pop();
      _safeSetState(() {
        _isSidebarOpen = false;
      });
    }
  }

  /// Builds the sidebar header with proper focus handling
  Widget _buildSidebarHeader(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).dividerColor,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          if (_isSidebarOpen) ...[
            const Expanded(
              child: Text(
                'Career Compass',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
          IconButton(
            focusNode: _focusNode,
            icon: Icon(_isSidebarOpen ? Icons.menu_open : Icons.menu),
            onPressed: () {
              _safeSetState(() {
                _isSidebarOpen = !_isSidebarOpen;
              });
            },
            tooltip: _isSidebarOpen ? 'Collapse sidebar' : 'Expand sidebar',
          ),
        ],
      ),
    );
  }

  /// Builds desktop sidebar with improved gesture handling
  Widget _buildDesktopSidebar(BuildContext context, int selectedIndex) {
    return GestureDetector(
      onHorizontalDragEnd: (details) {
        if (!_isMounted) return;

        const double minVelocity = 100.0;
        if (details.primaryVelocity != null) {
          if (details.primaryVelocity! > minVelocity) {
            // Swiped right - open sidebar
            _safeSetState(() {
              _isSidebarOpen = true;
            });
          } else if (details.primaryVelocity! < -minVelocity) {
            // Swiped left - close sidebar
            _safeSetState(() {
              _isSidebarOpen = false;
            });
          }
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        width: _isSidebarOpen ? _kDesktopSidebarExpandedWidth : _kDesktopSidebarCollapsedWidth,
        child: Column(
          children: [
            _buildSidebarHeader(context),
            Expanded(
              child: NavigationRail(
                selectedIndex: selectedIndex >= 0 && selectedIndex < _navigationDestinations.length
                    ? selectedIndex
                    : 0,
                onDestinationSelected: (index) => _onDestinationSelected(context, index),
                labelType: NavigationRailLabelType.none,
                backgroundColor: Theme.of(context).colorScheme.surface,
                minWidth: _kDesktopSidebarCollapsedWidth,
                extended: _isSidebarOpen,
                destinations: _navigationDestinations.map((destination) {
                  return NavigationRailDestination(
                    icon: Icon(destination['icon']),
                    selectedIcon: Icon(destination['selectedIcon']),
                    label: Text(destination['label']),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Builds mobile drawer with focus management
  Widget _buildMobileDrawer(BuildContext context, int selectedIndex) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: Text(
              'Career Compass',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimary,
                fontSize: 24,
              ),
            ),
          ),
          ..._navigationDestinations.asMap().entries.map((entry) {
            int idx = entry.key;
            Map<String, dynamic> destination = entry.value;
            return ListTile(
              leading: Icon(
                idx == selectedIndex ? destination['selectedIcon'] : destination['icon'],
                color: idx == selectedIndex
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.onSurface,
              ),
              title: Text(destination['label']),
              selected: idx == selectedIndex,
              onTap: () => _onDestinationSelected(context, idx),
            );
          }).toList(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_isMounted) {
      return const SizedBox.shrink();
    }

    final currentLocation = GoRouterState.of(context).uri.path;
    final selectedIndex = _getSelectedIndex(currentLocation);

    return Focus(
      child: Scaffold(
        key: _scaffoldKey,
        appBar: _isMobileLayout
            ? AppBar(
                title: Text('Career Compass',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary)),
                leading: IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () {
                    _scaffoldKey.currentState?.openDrawer();
                    _safeSetState(() {
                      _isSidebarOpen = true;
                    });
                  },
                ),
              )
            : null,
        drawer: _isMobileLayout ? _buildMobileDrawer(context, selectedIndex) : null,
        body: Row(
          children: [
            if (!_isMobileLayout) _buildDesktopSidebar(context, selectedIndex),
            Expanded(
              child: Focus(
                child: widget.child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
