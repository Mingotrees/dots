import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons/lucide_icons.dart';

class NavigationSidebar extends StatefulWidget {
  const NavigationSidebar({Key? key}) : super(key: key);

  @override
  _NavigationSidebarState createState() => _NavigationSidebarState();
}

class _NavigationSidebarState extends State<NavigationSidebar> {
  // bool _isCollapsed = false; // local UI state, no BLoC needed

  @override
  Widget build(BuildContext context) {
    // Use go_router or your router to determine active route
    // final location = GoRouterState.of(context).location;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 50,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
            iconSize: 30,
            onPressed: () {},
            icon: Icon(
              LucideIcons.menu, 
              color: Colors.white, 
              size: 30,
            ),

            style: IconButton.styleFrom(
              backgroundColor: Colors.black.withAlpha(60),
              foregroundColor: Colors.white,
              shape: const CircleBorder(),
            ),
          )
        ],
      ),
    );
  }
}