import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class BinScreen extends StatefulWidget {
  const BinScreen({super.key});

  @override
  State<BinScreen> createState() => _BinScreenState();
}

class _BinScreenState extends State<BinScreen> {
  // Keep the default value as true (EMPTY) until data is received from the database
  bool _isEmpty = true; 
  
  // Creating a reference to Firebase Realtime Database
  // 'bin_status' is the key inside your Firebase database
  late final DatabaseReference _binRef;

  @override
  void initState() {
    super.initState();
    try {
      _binRef = FirebaseDatabase.instanceFor(
        app: Firebase.app(),
        databaseURL: 'https://waterhyacinth2-5af47-default-rtdb.firebaseio.com',
      ).ref('bin_status');
    } catch (_) {
      _binRef = FirebaseDatabase.instance.ref('bin_status');
    }
    // Starts listening to the database as soon as the app opens
    _listenToDatabase();
  }

  // Function to get real-time live data from the database
  void _listenToDatabase() {
    _binRef.onValue.listen((DatabaseEvent event) {
      final data = event.snapshot.value;
      
      if (data != null) {
        setState(() {
          // If the database value is 'empty', _isEmpty becomes true.
          // If the value is 'full' or anything else, _isEmpty becomes false (FULL).
          _isEmpty = (data.toString().toLowerCase() == 'empty'); 
        });
      }
    }, onError: (error) {
      // To catch and inspect if any database errors occur
      debugPrint("Database Error: $error");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF070809), // Black background
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildStatusCard(),
              const SizedBox(height: 20),
              _buildStateCards(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF10B981), // Green header box
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Text(
            'Bin Monitoring',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'Current bin condition',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 14,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF121418),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: const Color(0xFF10B981),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.delete, color: Colors.white, size: 26),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Status',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  // Status message automatically updates based on the database value
                  _isEmpty 
                      ? 'The bin is empty and ready for use.' 
                      : 'The bin is full and needs to be cleared.',
                  style: const TextStyle(fontSize: 13, color: Colors.white54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStateCards() {
    return Row(
      children: [
        // EMPTY Card
        _buildStateCard(
          title: 'EMPTY',
          subtitle: 'The bin is now ready for collect.',
          isActive: _isEmpty,
          // Shows a green tick circle if empty, otherwise an empty square
          icon: _isEmpty ? Icons.check_circle : Icons.crop_square,
        ),
        const SizedBox(width: 14),
        // FULL Card
        _buildStateCard(
          title: 'FULL',
          subtitle: 'This sensor indicates bin collect is almost full.',
          isActive: !_isEmpty,
          // Shows a green tick circle if full, otherwise an empty square
          icon: !_isEmpty ? Icons.check_circle : Icons.crop_square,
        ),
      ],
    );
  }

  Widget _buildStateCard({
    required String title,
    required String subtitle,
    required bool isActive,
    required IconData icon,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF121418),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isActive ? const Color(0xFF10B981) : Colors.white12,
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                // Only the active container gets a green background, the other remains an empty square outline
                color: isActive ? const Color(0xFF10B981) : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
                border: isActive 
                    ? null 
                    : Border.all(color: const Color(0xFF10B981), width: 1.5),
              ),
              child: Icon(
                icon,
                color: isActive ? Colors.white : const Color(0xFF10B981),
                size: 22,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isActive ? Colors.white : Colors.white70,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 13,
                color: isActive ? Colors.white70 : Colors.white38,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}