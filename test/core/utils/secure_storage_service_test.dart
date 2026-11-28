import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workbridge/core/utils/secure_storage_service.dart';

class _FakeSecureStorage extends Fake implements FlutterSecureStorage {
  final Map<String, String> store = {};

  @override
  Future<void> write({
    required String key,
    required String? value,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    if (value == null) {
      store.remove(key);
    } else {
      store[key] = value;
    }
  }

  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    return store[key];
  }

  @override
  Future<void> delete({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    store.remove(key);
  }

  @override
  Future<void> deleteAll({
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    store.clear();
  }
}

void main() {
  late _FakeSecureStorage fakeStorage;
  late SecureStorageService service;

  setUp(() {
    fakeStorage = _FakeSecureStorage();
    service = SecureStorageService(storage: fakeStorage);
  });

  test(
    'isLoggedIn returns false when no token is saved and true when saved',
    () async {
      expect(await service.isLoggedIn(), isFalse);

      await service.saveToken('');
      expect(await service.isLoggedIn(), isFalse);

      await service.saveToken('abc.def.ghi');
      expect(await service.isLoggedIn(), isTrue);
    },
  );

  test(
    'clearSession removes auth keys while keeping first launch state',
    () async {
      await service.setFirstLaunchCompleted();
      await service.saveToken('token');
      await service.saveRefreshToken('refresh');
      await service.saveTokenExpiration('2026-12-01T00:00:00Z');
      await service.saveUserRole('job_seeker');

      await service.clearSession();

      expect(await service.isFirstLaunch(), isFalse);
      expect(await service.getToken(), isNull);
      expect(await service.getRefreshToken(), isNull);
      expect(await service.getTokenExpiration(), isNull);
      expect(await service.getUserRole(), isNull);
      expect(await service.isLoggedIn(), isFalse);
    },
  );
}
