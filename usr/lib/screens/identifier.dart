import 'package:flutter/material.dart';

class IdentifierScreen extends StatefulWidget {
  const IdentifierScreen({super.key});

  @override
  State<IdentifierScreen> createState() => _IdentifierScreenState();
}

class _IdentifierScreenState extends State<IdentifierScreen> {
  bool _isScanning = false;
  bool _scanComplete = false;

  void _startScan() {
    setState(() {
      _isScanning = true;
      _scanComplete = false;
    });

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isScanning = false;
          _scanComplete = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'AI Component Identifier',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.cyanAccent,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 24),
          Center(
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxHeight: 400),
              constraints: const BoxConstraints(maxWidth: 600),
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E2C),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.cyan.withOpacity(0.5), width: 2),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.cloud_upload_outlined,
                    size: 80,
                    color: Colors.cyan.withOpacity(0.8),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Drag & Drop Image or Click to Upload',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white70),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: _isScanning ? null : _startScan,
                    icon: const Icon(Icons.camera_alt),
                    label: Text(_isScanning ? 'Scanning...' : 'Upload & Identify'),
                  ),
                  if (_isScanning) ...[
                    const SizedBox(height: 24),
                    const LinearProgressIndicator(color: Colors.cyanAccent),
                    const SizedBox(height: 8),
                    const Text('Analyzing component features...', style: TextStyle(color: Colors.cyanAccent)),
                  ]
                ],
              ),
            ),
          ),
          if (_scanComplete) ...[
            const SizedBox(height: 32),
            _buildResultCard(context),
          ]
        ],
      ),
    );
  }

  Widget _buildResultCard(BuildContext context) {
    return Card(
      color: const Color(0xFF1E1E2C),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: Colors.cyanAccent)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Identification Result',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.green),
                  ),
                  child: const Text('Confidence: 98%', style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const Divider(color: Colors.white24, height: 32),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.memory, size: 60, color: Colors.cyan),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('NPN Transistor (BC547)', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.cyanAccent)),
                      const SizedBox(height: 8),
                      const Text('Type: Bipolar Junction Transistor (BJT)', style: TextStyle(color: Colors.white70)),
                      const SizedBox(height: 16),
                      const Text('Function: Amplification and switching of electronic signals.', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text('Pin Diagram:', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.cyanAccent)),
            const SizedBox(height: 8),
            const Text('1: Collector (C) | 2: Base (B) | 3: Emitter (E)', style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 24),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download),
                  label: const Text('Download Report'),
                ),
                const SizedBox(width: 16),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.library_books),
                  label: const Text('View in Library'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
