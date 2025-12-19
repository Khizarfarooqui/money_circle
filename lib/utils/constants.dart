import 'package:financial_familia/common_imports.dart';
import 'package:intl/intl.dart';

import '../generated/assets.dart';
import '../theme/app_colors.dart';

const splashTimeoutInSec = 3;

const String fontFamily = Assets.fontsHeadingRegular;
const noWidget = SizedBox.shrink();

final noImagePlaceholder = DecoratedBox(
  decoration: BoxDecoration(color: Colors.grey.shade200),
  child: const Center(
    child: Icon(
      Icons.image_not_supported_outlined,
      color: Colors.black,
      size: 32,
    ),
  ),
);

final noImagePlaceholderS = DecoratedBox(
  decoration: BoxDecoration(color: Colors.grey.shade200),
  child: const Center(
    child: Icon(
      Icons.image_not_supported_outlined,
      color: Colors.black,
      size: 24,
    ),
  ),
);


final yyyyMMddFormatter = DateFormat("yyyy-MM-dd");
final MMMMyyyyFormatter = DateFormat("MMMM yyyy");
final dateFormatter = DateFormat("MMM. dd");
final timeFormatter = DateFormat("h:mm aa");
final longDateFormatter = DateFormat("MMMM d, yyyy");
final monthYearFormatter = DateFormat("MMM yyyy");

String passwordCriteria =
    'Your password must be at least 8 characters long and include at least one uppercase letter, one lowercase letter, and one number. Please revise your password to meet these criteria';

int passwordMaxLength = 12;
SizedBox spaceH2 = SizedBox(height: 0.02.sh);
SizedBox spaceH1 = SizedBox(height: 0.01.sh);
SizedBox spaceH3 = SizedBox(height: 0.03.sh);
SizedBox spaceH4 = SizedBox(height: 0.04.sh);
SizedBox spaceW2 = const SizedBox(width: 4);
SizedBox spaceW1 = const SizedBox(width: 8);
SizedBox spaceW3 = const SizedBox(width: 12);
SizedBox spaceW4 = const SizedBox(width: 16);

double verticalPadding = 0.04.sh;
double horizontalPadding = 0.04.sw;

const List<Color> colors = [
  Colors.white,
  AppColors.lightGreenColor100,
  AppColors.darkSurfaceBlue,
  AppColors.lightYellowColor,
  AppColors.lightPinkColor,
  AppColors.greyColor500,
  AppColors.softPurpleColor,
  AppColors.softBlueColor,
];

/// Valid report types for Circle reporting API
const List<String> reportTypes = [
  "Harmful, misleading, or damaging behaviour",
  "Disrespectful or inappropriate behaviour",
  "Goes against community guidelines or terms",
  "Fake or pretending to be someone else",
  "other",
  "Fake Accounts",
];

