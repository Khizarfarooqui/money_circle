import 'package:get_storage/get_storage.dart';

import '../common_imports.dart';

class ColorTheme extends GetxController {
  static Rx<Color> scaffoldBg = Rx<Color>(Colors.white);
  final _storage = GetStorage();
  final _key = 'scaffold_color';

  void resetColor() {
    scaffoldBg.value = Colors.white;
    _storage.remove(_key);
  }


  @override
  void onInit() {
    super.onInit();
    final savedColorValue = _storage.read(_key);
    if (savedColorValue != null) {
      scaffoldBg.value = Color(savedColorValue);
    }
  }

  void setColor(Color color) {
    scaffoldBg.value = color;
    _storage.write(_key, color.value);
  }
}