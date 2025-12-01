import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/services/notification_service.dart';

class ScannerRepository {
  final AppDatabase _db;
  final NotificationService _notifications = NotificationService();

  final TextRecognizer _recognizer = TextRecognizer(
    script: TextRecognitionScript.latin,
  );

  ScannerRepository(this._db);

  Future<RecognizedText> scanImage(String imagePath) async {
    final inputImage = InputImage.fromFilePath(imagePath);
    try {
      final recognizedText = await _recognizer.processImage(inputImage);
      return recognizedText;
    } catch (e) {
      throw Exception('AI Scan Failed: $e');
    }
  }

  Future<int> saveReceipt({
    required String path,
    required double price,
    required String merchant,
    DateTime? warrantyDate,
  }) async {
    final id = await _db.insertReceipt(
      ReceiptsCompanion(
        merchantName: Value(merchant),
        totalAmount: Value(price),
        purchaseDate: Value(DateTime.now()),
        imagePath: Value(path),
        warrantyDate: Value(warrantyDate),
      ),
    );

    if (warrantyDate != null) {
      await _notifications.scheduleWarrantyReminder(
        id: id,
        merchantName: merchant,
        expiryDate: warrantyDate,
      );
    }
    return id;
  }

  Future<void> deleteReceipt(int id) async {
    await _db.deleteReceipt(id);
  }

  Stream<List<Receipt>> watchAllReceipts() {
    return _db.select(_db.receipts).watch();
  }

  void dispose() {
    _recognizer.close();
  }
}
