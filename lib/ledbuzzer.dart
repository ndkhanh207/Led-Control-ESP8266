import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

void main() {
  runApp(ControlPage());
}

class ControlPage extends StatefulWidget {
  const ControlPage({super.key});

  @override
  State<ControlPage> createState() => _ControlPageState();
}

class _ControlPageState extends State<ControlPage> {
  final DatabaseReference _database = FirebaseDatabase.instance.ref();
  bool _isLedOn = false;
  bool _isBuzzerOn = false;
  double _brightness = 0;

  void _toggleLed() {
    _database.child('led_status').set(_isLedOn ? 'off' : 'on');
  }

  void _setBrightness(double _brightness) {
    _database.child('brightness').set(_brightness);
  }

  void _toggleBuzzer() {
    _database.child('buzzer_status').set(_isBuzzerOn ? 'off' : 'on');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('IoT Led & Buzzer Control')),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Led On/Off", style: TextStyle(fontSize: 20)),
                  Switch(
                    value: _isLedOn,
                    onChanged: (newValue) {
                      _toggleLed();
                      setState(() {
                        _isLedOn = newValue;
                      });
                    },
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: const Text(
                "LED Brightness",
                style: TextStyle(fontSize: 20),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Slider(
                value: _brightness,
                min: 0,
                max: 255,
                divisions: 51,
                label: "${(_brightness / 255 * 100).round()}%",
                onChanged: (value) {
                  setState(() {
                    _brightness = value;
                  });
                  _setBrightness(value);
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Buzzer On/Off", style: TextStyle(fontSize: 20)),
                  Switch(
                    value: _isBuzzerOn,
                    onChanged: (newValue) {
                      _toggleBuzzer();
                      setState(() {
                        _isBuzzerOn = newValue;
                      });
                    },
                  ),
                ],
              ),
            ),

            Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Card(
                  color: Colors.white,
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Control Data: ",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "LED State: ${_isLedOn ? 'ON' : 'OFF'}",
                          style: const TextStyle(fontSize: 16),
                        ),
                        Text(
                          "LED Brightness: ${(_brightness / 255 * 100).round()}%",
                          style: const TextStyle(fontSize: 16),
                        ),
                        Text(
                          "Buzzer State: ${_isBuzzerOn ? 'ON' : 'OFF'}",
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
