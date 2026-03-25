import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart'; //sticky notes on a fridge - store values through key:value pair
import 'package:audioplayers/audioplayers.dart';

class CounterPage extends StatefulWidget {
  final String zikrTitle;
  const CounterPage({super.key, required this.zikrTitle});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;
  final AudioPlayer _player = AudioPlayer();

  @override
  void initState() { //life cycle function
    super.initState();
    _loadCounter(); //this one actually saves and keeps the counting in memory
  }

  // --- SAVE/LOAD FUNCTIONS ---

  Future<void> _loadCounter() async { //asynchronous programming
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _counter = (prefs.getInt(widget.zikrTitle) ?? 0);
    });
  }

  Future<void> _incrementCounter() async {
    final prefs = await SharedPreferences.getInstance();
    bool allowVibration = prefs.getBool('isVibration') ?? true;
    bool allowSound = prefs.getBool('isSound') ?? true;

    if (allowVibration) {
      HapticFeedback.lightImpact();
    }

    if (allowSound) {
      _player.play(AssetSource('audio/click.mp3'));
    }
    setState(() {
      _counter++;
    });
    await prefs.setInt(widget.zikrTitle, _counter);
  }

  Future<void> _decrementCounter() async {
    if (_counter > 0) {
      HapticFeedback.lightImpact();
      final prefs = await SharedPreferences.getInstance();
      setState(() {
        _counter--;
      });
      await prefs.setInt(widget.zikrTitle, _counter);
    }
  }

  // --- NEW: RESET FUNCTION ---
  Future<void> _resetCounter() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _counter = 0;
    });
    await prefs.setInt(widget.zikrTitle, 0);
  }

  @override
  Widget build(BuildContext context) { //lego set, individual bricks
    return Scaffold( //screen
      appBar: AppBar(
        title: Text(widget.zikrTitle),
        centerTitle: true,
        // --- REFRESH BUTTON ON TOP CORNER ---
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetCounter,
            tooltip: 'Reset Count',
          ),
        ],
      ),
      body: Center(
        child: Column( // allows multiple widgets to be on top of one another
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('$_counter', style: const TextStyle(fontSize: 80, fontWeight: FontWeight.bold)),
            
            const SizedBox(height: 50),
            
            // --- ACTION BUTTONS ---
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Remove Button
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline, size: 40),
                  onPressed: _decrementCounter,
                  color: Colors.red,
                ),
                const SizedBox(width: 30),
                // Tap Button
                GestureDetector(
                  onTap: _incrementCounter,
                  child: Container(
                    height: 150,
                    width: 150,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(child: Text("TAP", style: TextStyle(fontSize: 24))),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}