import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: splashScreen(),
    );
  }
}

class splashScreen extends StatefulWidget{
  @override
  State<splashScreen> createState() => _splashScreenState();
}

class _splashScreenState extends State<splashScreen> {
  @override
  void initState(){
    super.initState();
    Timer(Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>StopwatchScreen()));
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Image.asset("assets/ball.png"),
      ),
    );
  }
}

class StopwatchScreen extends StatefulWidget {
  @override
  _StopwatchScreenState createState() => _StopwatchScreenState();
}

class _StopwatchScreenState extends State<StopwatchScreen> {
  Timer? _timer;
  int _milliseconds = 0;
  bool _isRunning = false;

  String _selectedPitch = "22 yards";
  List<double> _history = [];

  double _lastSpeedKMH = 0;

  // Pitch meters
  double get _pitchMeters {
    return _selectedPitch == "22 yards" ? 20.12 : 21.95;
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(milliseconds: 10), (timer) {
      setState(() {
        _milliseconds += 10;
      });
    });
  }

  void _stopTimer() {
    _timer?.cancel();

    if (_milliseconds > 0) {
      double speed = _speedKMH;

      setState(() {
        _lastSpeedKMH = speed;

        _history.insert(0, speed);
        if (_history.length > 5) _history.removeLast();

        _milliseconds = 0; // 🔁 auto reset
      });
    }
  }

  void _toggleTimer() {
    if (_isRunning) {
      _stopTimer();
    } else {
      _startTimer();
    }

    setState(() {
      _isRunning = !_isRunning;
    });
  }

  String _formatTime(int ms) {
    int seconds = ms ~/ 1000;
    int milli = (ms % 1000) ~/ 10;
    return "${seconds.toString().padLeft(2, '0')}.${milli.toString().padLeft(2, '0')}";
  }

  // Speed calculations
  double get _speedMS {
    if (_milliseconds == 0) return 0;
    return _pitchMeters / (_milliseconds / 1000);
  }

  double get _speedKMH => _speedMS * 3.6;

  double get _speedMPH => _lastSpeedKMH * 0.621371;

  // 🎨 Speed color logic
  Color _getSpeedColor(double speed) {
    if (speed < 90) return Colors.green;
    if (speed < 120) return Colors.yellow;
    if (speed < 140) return Colors.orange;
    return Colors.red;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color speedColor = _getSpeedColor(_lastSpeedKMH);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Speed Ball",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        leading: Icon(Icons.sports_cricket),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [

              // 🔽 Pitch Dropdown
              DropdownButton<String>(
                value: _selectedPitch,
                dropdownColor: Colors.grey[900],
                style: TextStyle(color: Colors.white, fontSize: 18),
                items: ["22 yards", "24 yards"]
                    .map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(e),
                ))
                    .toList(),
                onChanged: (val) {
                  setState(() => _selectedPitch = val!);
                },
              ),

              SizedBox(height: 30),

              // ⏱ Timer
              Text(
                _formatTime(_milliseconds),
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 40),

              // ▶️ Start/Stop Button
              GestureDetector(
                onTap: _toggleTimer,
                child: Container(
                  width: 130,
                  height: 130,
                  decoration: BoxDecoration(
                    color: _isRunning ? Colors.red : Colors.green,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: (_isRunning ? Colors.red : Colors.green)
                            .withOpacity(0.6),
                        blurRadius: 20,
                        spreadRadius: 5,
                      )
                    ],
                  ),
                  child: Center(
                    child: Text(
                      _isRunning ? "STOP" : "START",
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 40),

              // ⚡ Speed Display (BIG + COLORED)
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: speedColor, width: 2),
                ),
                child: Column(
                  children: [
                    Text("BALL SPEED",
                        style: TextStyle(color: Colors.grey)),

                    SizedBox(height: 10),

                    Text(
                      "${_lastSpeedKMH.toStringAsFixed(1)} km/h",
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: speedColor,
                      ),
                    ),

                    Text(
                      "${_speedMPH.toStringAsFixed(1)} mph",
                      style: TextStyle(
                        fontSize: 20,
                        color: speedColor.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // 📊 History
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Last Speeds",
                    style: TextStyle(color: Colors.white70, fontSize: 18)),
              ),

              SizedBox(height: 10),

              Expanded(
                child: ListView.builder(
                  itemCount: _history.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Icon(Icons.speed,
                          color: _getSpeedColor(_history[index])),
                      title: Text(
                        "${_history[index].toStringAsFixed(1)} km/h",
                        style: TextStyle(color: Colors.white),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}