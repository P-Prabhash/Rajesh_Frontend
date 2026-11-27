import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../navigation/jewellery_sidebar.dart';
import '../widgets/jewellery_topbar.dart';

class JewelleryLayout extends StatefulWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;
  final Widget child;

  const JewelleryLayout({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
    required this.child,
  });

  @override
  State<JewelleryLayout> createState() => _JewelleryLayoutState();
}

class _JewelleryLayoutState extends State<JewelleryLayout> {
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

    final currentPageTitle = widget.selectedIndex < JewellerySidebar.allItems.length
        ? JewellerySidebar.allItems[widget.selectedIndex].title
        : 'Dashboard';

    return Scaffold(
      drawer: isDesktop
          ? null
          : Drawer(
              child: JewellerySidebar(
                selectedIndex: widget.selectedIndex,
                onItemSelected: (index) {
                  Navigator.pop(context);
                  widget.onItemSelected(index);
                },
              ),
            ),
      body: Row(
        children: [
          // Desktop Fixed / Collapsible Sidebar
          if (isDesktop)
            JewellerySidebar(
              selectedIndex: widget.selectedIndex,
              onItemSelected: widget.onItemSelected,
              isCollapsed: _isSidebarCollapsed,
            ),

          // Main Area: Topbar + Page Content
          Expanded(
            child: Column(
              children: [
                JewelleryTopbar(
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
