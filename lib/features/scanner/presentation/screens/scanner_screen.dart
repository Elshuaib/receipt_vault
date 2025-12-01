import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
        final rawText = await repo.scanImage(photo.path);
        final detectedName = _extractMerchantName(rawText);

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

  String _extractMerchantName(String rawText) {
    final lines = rawText.split('\n');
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
    ];

    for (int i = 0; i < lines.length && i < 5; i++) {
      String line = lines[i].trim();
      if (line.length < 3) continue;

      String lower = line.toLowerCase();
      bool isIgnored = false;

      for (final word in ignoreWords) {
        if (lower.contains(word)) {
          isIgnored = true;
          break;
        }
      }

      if (!isIgnored) {
        return line;
      }
    }
    return "Scanned Receipt";
  }
}
