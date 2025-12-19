

import '../utils/enum/server_type.dart';

abstract class ApiSecrets {
  static const _testUrl = "";
  static const _liveUrl = "";
  static const termsUrl =
      "";
  static const privacyUrl =
      "";
  static const bookUrl =
      "";

  static String baseUrl = '';

  static setBaseUrl(ServerType forServerType) {
    baseUrl = switch (forServerType) {
      ServerType.mock => '',
      ServerType.test => _testUrl,
      ServerType.live => _liveUrl,
    };
  }

  static String get getBaseUrl => baseUrl;

  static imageUrlFor(String path) => "$baseUrl/$path";
}
