import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/app_database.dart';
import '../../data/scanner_repository.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});

final scannerRepositoryProvider = Provider<ScannerRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return ScannerRepository(db);
});

final receiptListProvider = StreamProvider<List<Receipt>>((ref) {
  final repository = ref.watch(scannerRepositoryProvider);
  return repository.watchAllReceipts();
});

class ScannerController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {
    return null;
  }

  Future<void> processImage(
    String imagePath, {
    DateTime? warrantyDate,
    String? merchantName,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(scannerRepositoryProvider);

      // FIX: Get the object, then extract the .text property
      final recognitionResult = await repo.scanImage(imagePath);
      final rawText = recognitionResult.text;

      // LOGIC RESTORED: Strict regex for standard receipts (e.g., 10.99)
      final RegExp pricePattern = RegExp(r'\d+\.\d{2}');
      final matches = pricePattern.allMatches(rawText);
      double maxPrice = 0.0;

      for (final m in matches) {
        String cleanNum = m.group(0)?.replaceAll(',', '') ?? '0';
        final val = double.tryParse(cleanNum) ?? 0;
        if (val > maxPrice) maxPrice = val;
      }

      await repo.saveReceipt(
        path: imagePath,
        price: maxPrice,
        merchant: merchantName ?? "Scanned Receipt",
        warrantyDate: warrantyDate,
      );
    });
  }

  Future<void> deleteReceipt(int id) async {
    await AsyncValue.guard(() async {
      final repo = ref.read(scannerRepositoryProvider);
      await repo.deleteReceipt(id);
    });
  }
}

final scannerControllerProvider =
    AsyncNotifierProvider<ScannerController, void>(() {
      return ScannerController();
    });
