import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsPage extends StatefulWidget {

  final Function(bool) onThemeChanged;
  final bool isDarkMode;
  const SettingsPage({
    super.key,
    required this.onThemeChanged,
    required this.isDarkMode
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {

  bool isSoundEnabled = false;
  bool isVibrationEnabled = false;

  late final SharedPreferences prefs;

  @override
  void initState () {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    prefs = await SharedPreferences.getInstance();
    isSoundEnabled = prefs.getBool("isSound") ?? false;
    isVibrationEnabled = prefs.getBool("isVibrate") ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24.0),
      child: Column(
        children: [
          SwitchListTile(
            title: Text("Sound"),
            subtitle: Text("Play sound while counting."),
            value: isSoundEnabled, onChanged: (value) {
              setState(() {
                isSoundEnabled = value;
              });
              prefs.setBool("isSound", value);
            },
          ),
          SwitchListTile(
            title: Text("Vibration"),
            subtitle: Text("Vibrate device while counting."),
            value: isVibrationEnabled, onChanged: (value) {
              setState(() {
                isVibrationEnabled = value;
              });
              prefs.setBool("isVibrate", value);
            },
          ),
          SwitchListTile(
            title: Text("Dark Mode"),
            subtitle: Text("Choose dark mode."),
            value: widget.isDarkMode, onChanged: (value) {
              setState(() {
                widget.onThemeChanged(value);
                prefs.setBool("isDarkMode", value);
              });
            },
          ),
        ],
      ),
    );
  }
}