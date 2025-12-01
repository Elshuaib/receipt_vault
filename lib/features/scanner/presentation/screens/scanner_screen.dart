import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart'; // Import this
import 'package:image_picker/image_picker.dart';
import '../providers/scanner_provider.dart';

class ScannerScreen extends ConsumerStatefulWidget {
  const ScannerScreen({super.key});

  @override
  ConsumerState<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends ConsumerState<ScannerScreen> {
  bool _isScanning = false;

  @override
  Widget build(BuildContext context) {
    final scanState = ref.watch(scannerControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("New Receipt")),
      body: Center(
        child: _isScanning || scanState.isLoading
            ? const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 20),
                  Text("Analyzing Receipt..."),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.receipt_long, size: 100, color: Colors.grey),
                  const SizedBox(height: 20),
                  const Text(
                    "Snap a photo to auto-extract details",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                    ),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text("Scan Camera"),
                    onPressed: () => _handleScan(ImageSource.camera),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: () => _handleScan(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library),
                    label: const Text("Pick from Gallery"),
                  ),
                ],
              ),
      ),
    );
  }

  Future<void> _handleScan(ImageSource source) async {
    final picker = ImagePicker();
    final photo = await picker.pickImage(source: source);

    if (photo != null && mounted) {
      setState(() => _isScanning = true);

      try {
        final repo = ref.read(scannerRepositoryProvider);

        // 1. Get the FULL OBJECT (with coordinates/size)
        final RecognizedText recognitionResult = await repo.scanImage(
          photo.path,
        );

        // 2. Use the new Size-Based Logic
        final detectedName = _extractMerchantName(recognitionResult);

        if (!mounted) return;
        setState(() => _isScanning = false);

        _showConfirmationDialog(photo.path, detectedName);
      } catch (e) {
        setState(() => _isScanning = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  // --- NEW LOGIC: DETECT BY SIZE & POSITION ---
  String _extractMerchantName(RecognizedText result) {
    // 1. Flatten all lines into a single list
    List<TextLine> allLines = [];
    for (var block in result.blocks) {
      allLines.addAll(block.lines);
    }

    if (allLines.isEmpty) return "Scanned Receipt";

    // 2. Filter: Only look at the TOP 50% of the receipt.
    // (Store names are rarely at the bottom)
    // We roughly estimate the "bottom" by looking at the last line's position.
    double maxTop = 0;
    for (var line in allLines) {
      if (line.boundingBox.top > maxTop) maxTop = line.boundingBox.top;
    }
    double cutoff = maxTop * 0.5; // Top 50%

    var topLines = allLines
        .where((line) => line.boundingBox.top < cutoff)
        .toList();

    // 3. Sort by HEIGHT (Largest Text First)
    // The tallest bounding box usually means the biggest font.
    topLines.sort(
      (a, b) => b.boundingBox.height.compareTo(a.boundingBox.height),
    );

    // 4. Pick the first one that isn't on the Ignore List
    final ignoreWords = [
      'welcome',
      'receipt',
      'invoice',
      'copy',
      'merchant',
      'transaction',
      'sale',
      'tax',
      'tel:',
      'ph:',
      'date',
      'total',
    ];

    for (var line in topLines) {
      String text = line.text.trim();
      String lower = text.toLowerCase();

      // Skip very short lines (garbage)
      if (text.length < 3) continue;

      // Skip lines containing ignore words
      bool isIgnored = false;
      for (final word in ignoreWords) {
        if (lower.contains(word)) {
          isIgnored = true;
          break;
        }
      }

      if (!isIgnored) {
        return text; // Return the largest, valid text found!
      }
    }

    return "Scanned Receipt"; // Fallback
  }

  void _showConfirmationDialog(String imagePath, String initialName) async {
    String merchantName = initialName;
    DateTime? pickedDate;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        final textController = TextEditingController(text: merchantName);

        return AlertDialog(
          title: const Text("Receipt Details"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: textController,
                decoration: const InputDecoration(
                  labelText: "Store Name",
                  hintText: "e.g. Walmart",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              StatefulBuilder(
                builder: (context, setState) {
                  return OutlinedButton.icon(
                    icon: const Icon(Icons.calendar_today),
                    label: Text(
                      pickedDate == null
                          ? "Add Warranty Expiry?"
                          : "Expires: ${pickedDate.toString().split(' ')[0]}",
                    ),
                    onPressed: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now().add(
                          const Duration(days: 365),
                        ),
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(
                          const Duration(days: 365 * 5),
                        ),
                      );
                      if (date != null) {
                        setState(() => pickedDate = date);
                      }
                    },
                  );
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                merchantName = textController.text;
                Navigator.pop(ctx);
                ref
                    .read(scannerControllerProvider.notifier)
                    .processImage(
                      imagePath,
                      merchantName: merchantName,
                      warrantyDate: pickedDate,
                    );
                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }
}
