import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../../core/services/encryption_vault_service.dart';

LazyDatabase openEncryptedConnection() {
  return LazyDatabase(() async {
    // 1. استخراج مفتاح التشفير الآمن من Secure Enclave / KeyStore
    final cipherKey = await EncryptionVaultService.getOrCreateDatabaseKey();

    // 2. تحديد مسار ملف قاعدة البيانات
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'astrolabe_secure_os.sqlite'));

    return NativeDatabase.createInBackground(
      file,
      setup: (rawDb) {
        // 3. حقن مفتاح التشفير وضبط إعدادات الأمان 256-bit AES SQLCipher
        final escapedKey = cipherKey.replaceAll("'", "''");
        rawDb.execute("PRAGMA key = '$escapedKey';");
        try {
          rawDb.execute('PRAGMA cipher_compatibility = 4;');
          rawDb.execute('PRAGMA kdf_iter = 256000;'); // زيادة دورات اشتقاق المفتاح ضد هجمات القوة الغاشمة
        } catch (_) {
          // Ignored if standard SQLite is loaded in test fallbacks
        }
      },
    );
  });
}
