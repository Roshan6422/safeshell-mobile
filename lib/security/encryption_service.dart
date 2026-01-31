import 'package:cryptography/cryptography.dart';

class EncryptionService {
  final _algo = AesGcm.with256bits();

  Future<List<int>> encryptToBytes(List<int> clear, List<int> key32) async {
    final key = SecretKey(key32.sublist(0, 32));
    final nonce = _algo.newNonce();
    final box = await _algo.encrypt(clear, secretKey: key, nonce: nonce);
    return box.concatenation();
  }

  SecretBox secretBoxFromConcatenation(List<int> data) {
    return SecretBox.fromConcatenation(
      data,
      nonceLength: 12,
      macLength: 16,
    );
  }

  Future<List<int>> decryptFromBytes(List<int> enc, List<int> key32) async {
    final box = secretBoxFromConcatenation(enc);
    final key = SecretKey(key32.sublist(0, 32));
    return _algo.decrypt(box, secretKey: key);
  }
}
