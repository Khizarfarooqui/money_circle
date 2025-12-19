

import '../generated/assets.dart';

class AppLogoWidget extends StatelessWidget {
  const AppLogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      Assets.pngAppLogo,
      width: 64,
      height: 34,
    );
  }
}
