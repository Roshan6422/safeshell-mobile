import 'package:local_auth/local_auth.dart';

class BiometricService {
  final _auth = LocalAuthentication();

  Future<bool> canUse() async {
    final can = await _auth.canCheckBiometrics;
    final supported = await _auth.isDeviceSupported();
    return can && supported;
  }

  Future<bool> verify({String reason = 'Unlock SafeShell'}) async {
    if (!await canUse()) return false;
    return _auth.authenticate(
      localizedReason: reason,
      options: const AuthenticationOptions(biometricOnly: false),
    );
  }
}
