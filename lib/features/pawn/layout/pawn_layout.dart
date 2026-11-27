import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../navigation/pawn_sidebar.dart';
import '../widgets/pawn_topbar.dart';

class PawnLayout extends StatefulWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;
  final Widget child;

  const PawnLayout({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
    required this.child,
  });

  @override
  State<PawnLayout> createState() => _PawnLayoutState();
}

class _PawnLayoutState extends State<PawnLayout> {
  bool _isSidebarCollapsed = false;

  void _toggleSidebar() {
    setState(() {
      _isSidebarCollapsed = !_isSidebarCollapsed;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveHelper.isDesktop(context) ||
        ResponsiveHelper.isLaptop(context);

    final currentPageTitle = widget.selectedIndex < PawnSidebar.items.length
        ? PawnSidebar.items[widget.selectedIndex].title
        : 'Dashboard';

    return Scaffold(
      drawer: isDesktop
          ? null
          : Drawer(
              child: PawnSidebar(
                selectedIndex: widget.selectedIndex,
                onItemSelected: (index) {
                  Navigator.pop(context);
                  widget.onItemSelected(index);
                },
              ),
            ),
      body: Row(
        children: [
          // Full-Height Collapsible Desktop Sidebar
          if (isDesktop)
            PawnSidebar(
              selectedIndex: widget.selectedIndex,
              onItemSelected: widget.onItemSelected,
              isCollapsed: _isSidebarCollapsed,
            ),

          // Main Content Area: Topbar Attached + Screen Content
          Expanded(
            child: Column(
              children: [
                PawnTopbar(
                  currentPageTitle: currentPageTitle,
                  onToggleSidebar: () {
                    if (isDesktop) {
                      _toggleSidebar();
                    } else {
                      Scaffold.of(context).openDrawer();
                    }
                  },
                ),
                Expanded(
                  child: Container(
                    color: AppColors.mainBackground,
                    child: widget.child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
