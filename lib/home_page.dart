import 'package:flutter/material.dart';
import 'counter_page.dart';
import 'zikr_list.dart';
import 'settings_page.dart';

class HomePage extends StatefulWidget {

  final Function(bool) onThemeChanged;
  final bool isDarkMode;
  const HomePage({
    super.key,
    required this.onThemeChanged,
    required this.isDarkMode
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 1. Tracks which tab is active
  int _selectedIndex = 0;

  // 2. Tracks which Zikr was clicked (Default is 'General')
  String _currentZikr = "Tasbeeh";

  // 3. The Function that ZikrList will call
  void _handleZikrSelection(String name) {
    setState(() {
      _currentZikr = name; // Update the name
      _selectedIndex = 0;  // Jump to Counter Tab (Index 0)
    });
  }

  @override
  Widget build(BuildContext context) {
    // 4. Define pages inside build so they can receive updated data
    final List<Widget> _pages = [
      CounterPage(zikrTitle: _currentZikr), // Pass the name to the Counter
      ZikrList(onSelect: _handleZikrSelection), // Pass the function to the List
      SettingsPage(
        onThemeChanged: widget.onThemeChanged,
        isDarkMode: widget.isDarkMode,
      ),
    ];

    return Scaffold(
      // We keep the Drawer here so it's available on all tabs
      drawer: const Drawer(),
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.add_circle_outline), label: 'Counter'),
          NavigationDestination(icon: Icon(Icons.format_list_bulleted), label: 'Zikr List'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}