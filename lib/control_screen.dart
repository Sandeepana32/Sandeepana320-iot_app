import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class ControlScreen extends StatefulWidget {
  const ControlScreen({super.key});

  @override
  State<ControlScreen> createState() => _ControlScreenState();
}

class _ControlScreenState extends State<ControlScreen> {
  static const String _cameraUrl = 'http://192.168.4.1/capture';
  late final DatabaseReference _movementRef;
  late final DatabaseReference _collectRef;
  late final DatabaseReference _leftIrRef;
  late final DatabaseReference _rightIrRef;

  String _activeCommand = 'STOP';
  bool _isCollecting = false;
  bool _leftIrDetected = false;
  bool _rightIrDetected = false;

  @override
  void initState() {
    super.initState();
    try {
      final db = FirebaseDatabase.instanceFor(
        app: Firebase.app(),
        databaseURL: 'https://waterhyacinth2-5af47-default-rtdb.firebaseio.com',
      );
      _movementRef = db.ref('movement');
      _collectRef = db.ref('collect_status');
      _leftIrRef = db.ref('left_ir');
      _rightIrRef = db.ref('right_ir');
    } catch (_) {
      _movementRef = FirebaseDatabase.instance.ref('movement');
      _collectRef = FirebaseDatabase.instance.ref('collect_status');
      _leftIrRef = FirebaseDatabase.instance.ref('left_ir');
      _rightIrRef = FirebaseDatabase.instance.ref('right_ir');
    }

    _listenToCollectStatus();

    _listenToIrSensor(_leftIrRef, (detected) {
      if (mounted) {
        setState(() {
          _leftIrDetected = detected;
        });
      }
    });
    _listenToIrSensor(_rightIrRef, (detected) {
      if (mounted) {
        setState(() {
          _rightIrDetected = detected;
        });
      }
    });
  }

  void _listenToCollectStatus() {
    _collectRef.onValue.listen((DatabaseEvent event) {
      final value = event.snapshot.value?.toString().trim().toLowerCase();
      if (mounted) {
        setState(() {
          _isCollecting = (value == 'collect' ||
              value == 'collecting' ||
              value == 'true' ||
              value == '1' ||
              value == 'yes');
        });
      }
    }, onError: (error) {
      debugPrint('Error reading collect_status: $error');
    });
  }

  void _listenToIrSensor(DatabaseReference reference, void Function(bool) onChanged) {
    reference.onValue.listen((DatabaseEvent event) {
      onChanged(_isDetected(event.snapshot.value));
    }, onError: (error) {
      debugPrint('Error reading IR sensor: $error');
    });
  }

  bool _isDetected(Object? value) {
    if (value is bool) return value;
    if (value is num) return value != 0;
    final normalizedValue = value?.toString().trim().toLowerCase();
    return normalizedValue == 'true' ||
        normalizedValue == 'detect' ||
        normalizedValue == 'detected' ||
        normalizedValue == '1' ||
        normalizedValue == 'high';
  }

  Future<void> _sendMovementCommand(String command) async {
    setState(() {
      _activeCommand = command;
    });
    try {
      await _movementRef.set(command);
    } catch (e) {
      debugPrint("Error updating movement in Firebase: $e");
    }
  }

  Future<void> _toggleCollectStatus() async {
    final newCollectingState = !_isCollecting;
    final newStatusString = newCollectingState ? 'COLLECT' : 'NOT COLLECT';

    setState(() {
      _isCollecting = newCollectingState;
    });

    try {
      await _collectRef.set(newStatusString);
    } catch (e) {
      debugPrint("Error updating collect_status in Firebase: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF102A1F), Color(0xFF06110C)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section (Machine Control + DB ONLINE)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Machine Control',
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Live camera view and machine controls',
                          style: TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                    // DB ONLINE Capsule Button
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF064E3B).withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFF10B981), width: 1),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.wifi, color: Color(0xFF10B981), size: 16),
                          SizedBox(width: 6),
                          Text(
                            'DB ONLINE',
                            style: TextStyle(color: Color(0xFF10B981), fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 24),

                // Camera View Box
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0B2118),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFF164E36), width: 1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF10B981).withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.videocam, color: Color(0xFF34D399), size: 28),
                              ),
                              const SizedBox(width: 12),
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Camera View', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                                  Text('ESP32-CAM live stream', style: TextStyle(fontSize: 12, color: Colors.grey)),
                                ],
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF163A2A),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text('LIVE', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: AspectRatio(
                          aspectRatio: 4 / 3,
                          child: Image.network(
                            _cameraUrl,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return const Center(
                                child: CircularProgressIndicator(color: Color(0xFF34D399)),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.videocam_off, size: 48, color: Colors.grey),
                                  SizedBox(height: 12),
                                  Text(
                                    'Camera stream unavailable',
                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white),
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    'Check the ESP32-CAM URL and network connection.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(color: Colors.grey, fontSize: 12),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Movement Section Header
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.navigation, color: Color(0xFF34D399), size: 24),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Movement', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                        Text('Current: $_activeCommand', style: const TextStyle(fontSize: 12, color: Color(0xFF34D399), fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const Spacer(),
                    // Dynamic COLLECT / NOT COLLECT Button
                    SizedBox(
                      height: 40,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _isCollecting ? const Color(0xFF10B981) : const Color(0xFF334155),
                          side: BorderSide(
                            color: _isCollecting ? const Color(0xFF34D399) : Colors.white24,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          elevation: _isCollecting ? 4 : 0,
                        ),
                        onPressed: _toggleCollectStatus,
                        icon: Icon(
                          _isCollecting ? Icons.check_circle : Icons.play_arrow,
                          color: Colors.white,
                          size: 16,
                        ),
                        label: Text(
                          _isCollecting ? 'COLLECTING' : 'COLLECT',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontSize: 12,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Directional Buttons
                buildMovementButton('↑ FORWARD', const Color(0xFF10B981), 'FORWARD'),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: buildMovementButton('← LEFT', const Color(0xFF34D399), 'LEFT')),
                    const SizedBox(width: 12),
                    Expanded(child: buildMovementButton('→ RIGHT', const Color(0xFF059669), 'RIGHT')),
                  ],
                ),
                const SizedBox(height: 12),
                buildMovementButton('↓ BACKWARD', const Color(0xFF047857), 'BACKWARD'),
                const SizedBox(height: 12),
                buildMovementButton('■ STOP', const Color(0xFF065F46), 'STOP'),
                const SizedBox(height: 20),

                // IR Sensor Cards Section
                Row(
                  children: [
                    Expanded(child: _buildIrSensorCard('LEFT IR', _leftIrDetected)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildIrSensorCard('RIGHT IR', _rightIrDetected)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIrSensorCard(String title, bool isDetected) {
    final statusColor = isDetected ? const Color(0xFFEF4444) : const Color(0xFF10B981);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0B2118),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: statusColor.withValues(alpha: 0.7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.sensors, color: statusColor, size: 24),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(
            isDetected ? 'DETECT' : 'NO DETECT',
            style: TextStyle(color: statusColor, fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget buildMovementButton(String text, Color color, String command) {
    final isSelected = _activeCommand == command;
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? color.withValues(alpha: 0.8) : color,
          side: isSelected ? const BorderSide(color: Colors.white, width: 2) : BorderSide.none,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: isSelected ? 4 : 0,
        ),
        onPressed: () => _sendMovementCommand(command),
        child: Text(
          text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.2),
        ),
      ),
    );
  }
}