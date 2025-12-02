import 'dart:async';

import 'package:flutter/material.dart';

class Musicv2 extends StatefulWidget {
  const Musicv2({super.key});

  @override
  State<Musicv2> createState() => _Musicv2State();
}

class _Musicv2State extends State<Musicv2> {
  double _currentTime = 0.0; // seconds
  double _totalTime = 45.0 * 60; // 45 minutes (in seconds)
  bool _isPlaying = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_isPlaying && _currentTime < _totalTime) {
        setState(() {
          _currentTime++;
        });
      }
    });
  }

  void _togglePlay() {
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  String _formatTime(double seconds) {
    int m = (seconds ~/ 60);
    int s = (seconds % 60).toInt();
    return "${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.orangeAccent,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 50,
              left: 20,
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 28,
                  child: Icon(
                    Icons.close,
                    color: Colors.black,
                    size: 30,
                  ),
                ),
              ),
            ),

            Positioned(
              top: 50,
              right: 20,
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.grey,
                    radius: 28,
                    child: const Icon(
                      Icons.favorite_border,
                      color: Colors.white,
                      size: 30,

                    ),
                  ),
                  const SizedBox(width: 15),
                  CircleAvatar(
                    backgroundColor: Colors.grey,
                    radius: 28,
                    child: const Icon(
                      Icons.download_outlined,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ],
              ),
            ),
            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Night\nIsland",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        height: 0,
                        fontFamily: "Inter"
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "SLEEP MUSIC",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 70),

                  // Music Controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(
                            Icons.replay_10_outlined
                        ),
                        color: Colors.white,
                        iconSize: 45,
                        onPressed: () {
                          setState(() {
                            _currentTime = (_currentTime - 15).clamp(0, _totalTime);
                          });
                        },
                      ),
                      const SizedBox(width: 50),
                      GestureDetector(
                        onTap: _togglePlay,
                        child: Container(
                          width: 87,
                          height: 87,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.2),
                          ),
                          child: Center(
                            child: Icon(
                              _isPlaying ? Icons.pause : Icons.play_arrow,
                              color: Colors.white,
                              size: 35,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 50),
                      IconButton(
                        icon: const Icon(Icons.forward_10_outlined),
                        color: Colors.white,
                        iconSize: 45,
                        onPressed: () {
                          setState(() {
                            _currentTime = (_currentTime + 15).clamp(0, _totalTime);
                          });
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 50),

                  // Progress bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25.0),
                    child: Column(
                      children: [
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            activeTrackColor: Colors.white,
                            inactiveTrackColor: Colors.white.withOpacity(0.3),
                            thumbColor: Colors.white,
                            trackHeight: 3,
                            thumbShape: const RoundSliderThumbShape(
                              enabledThumbRadius: 6,
                            ),
                          ),
                          child: Slider(
                            value: _currentTime,
                            min: 0,
                            max: _totalTime,
                            onChanged: (value) {
                              setState(() {
                                _currentTime = value;
                              });
                            },
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _formatTime(_currentTime),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: Colors.white,
                                fontFamily: "HelveticaNeue",
                              ),
                            ),
                            Text(
                              _formatTime(_totalTime),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: Colors.white,
                                fontFamily: "HelveticaNeue",
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
