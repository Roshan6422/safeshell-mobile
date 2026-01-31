import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../security/encryption_service.dart';

class VaultStorageService {
  final _enc = EncryptionService();

  Future<Directory> _vaultDir() async {
    final base = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(base.path, 'vault'));
    if (!dir.existsSync()) dir.createSync(recursive: true);
    return dir;
  }

  Future<String> saveEncrypted({
    required File input,
    required List<int> keyBytes,
    required String outName,
  }) async {
    final clear = await input.readAsBytes();
    final encBytes = await _enc.encryptToBytes(clear, keyBytes);
    final dir = await _vaultDir();
    final out = File(p.join(dir.path, '$outName.ssv')); // SafeShell Vault file
    await out.writeAsBytes(encBytes, flush: true);
    return out.path;
  }
}
