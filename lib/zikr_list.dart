import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; // small permanent storage box in your phone where you can save simple data

class ZikrList extends StatefulWidget {
  final Function(String) onSelect; 

  const ZikrList({super.key, required this.onSelect});

  @override
  State<ZikrList> createState() => _ZikrListState();
}

class _ZikrListState extends State<ZikrList> {
  // Define names to use as keys
  final List<String> _zikrNames = ["SubhanAllah", "Alhamdulillah", "Allahu Akbar"];
  final Map<String, int> _counts = {};
  final Map<String, int> _goals = {"SubhanAllah": 33, "Alhamdulillah": 33, "Allahu Akbar": 34};

  @override
  void initState() {
    super.initState();
    _loadAllProgress(); // Load data when screen opens
  }

  // Load all counts from storage
  Future<void> _loadAllProgress() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      for (var name in _zikrNames) {
        _counts[name] = prefs.getInt(name) ?? 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) { //ui
    return Scaffold(
      appBar: AppBar(title: const Text("Daily Goals")),
      body: ListView.builder(
        itemCount: _zikrNames.length,
        itemBuilder: (context, index) {
          String name = _zikrNames[index];
          int current = _counts[name] ?? 0;
          int goal = _goals[name] ?? 33;
          double progress = (current / goal).clamp(0.0, 1.0);

          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(name),
              subtitle: Column(
                children: [
                  LinearProgressIndicator(value: progress),
                  Text("$current / $goal"),
                ],
              ),
              onTap: () => widget.onSelect(name), // Switch tab
            ),
          );
        },
      ),
    );
  }
}