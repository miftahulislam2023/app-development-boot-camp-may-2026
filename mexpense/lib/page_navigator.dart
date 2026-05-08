import 'package:flutter/material.dart';
import 'package:mexpense/pages/state.dart';
import 'package:mexpense/pages/profile.dart';
import 'package:mexpense/pages/home_page.dart';

class PageNavigator extends StatefulWidget {
    const PageNavigator({super.key});

    @override
    State<PageNavigator> createState() => _PageNavigatorState();
}

class _PageNavigatorState extends State<PageNavigator> {
    int selectedIndex = 0; // HomePage() is in the 0th index, which means HomePage will be displayed as default

    // List of pages to navigate
    final List<Widget> pages = [
        HomePage(),
        StatePage(),
        ProfilePage(),
    ];

    // Function to handle tab selection
    void onTabTapped(int index) {
        setState(() {
            selectedIndex = index;
        });
    }

    final List<BottomNavigationBarItem> navItem = const [
        BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined), label: 'State'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
    ];

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            body: pages[selectedIndex], // Display the selected page

            bottomNavigationBar: BottomNavigationBar(
                items: navItem,
                currentIndex: selectedIndex,
                onTap: onTabTapped,
                selectedItemColor: const Color(0xFF6A5AE0),
                unselectedItemColor: Colors.grey,
                showUnselectedLabels: true,
                type: BottomNavigationBarType.fixed,
                backgroundColor: Colors.white,
                elevation: 10,
            ),
        );
    }
}
